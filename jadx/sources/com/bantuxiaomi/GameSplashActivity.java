package com.bantuxiaomi;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.bantuxiaomi.a.a;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: QuickSdkSplashActivity.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class GameSplashActivity extends Activity {
    private ImageView a;
    private RelativeLayout c;
    private List<Integer> d = new ArrayList();
    private boolean b = false;

    public abstract int getBackgroundColor();

    public abstract void onSplashStop();

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        Log.d(a.k, "splashActivity onCreate");
        if (Extend.getInstance().isFunctionSupported(120)) {
            Extend.getInstance().callFunction(this, 120);
        } else {
            startSplash();
        }
    }

    public void startSplash() {
        if (getResources().getIdentifier("splash_img_0", "drawable", getPackageName()) == 0) {
            onSplashStop();
            return;
        }
        int i = 0;
        while (true) {
            int id = getResources().getIdentifier("splash_img_" + i, "drawable", getPackageName());
            i++;
            if (id == 0) {
                this.c = new RelativeLayout(this);
                this.c.setBackgroundColor(getBackgroundColor());
                this.c.setVisibility(4);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
                this.a = new ImageView(this);
                this.a.setScaleType(ImageView.ScaleType.CENTER_CROP);
                this.c.addView(this.a, new RelativeLayout.LayoutParams(-1, -1));
                setContentView(this.c, layoutParams);
                a(0);
                return;
            }
            this.d.add(Integer.valueOf(id));
        }
    }

    public void stopSplash() {
        onSplashStop();
    }

    private void a() {
        this.c = new RelativeLayout(this);
        this.c.setBackgroundColor(getBackgroundColor());
        this.c.setVisibility(4);
        RelativeLayout.LayoutParams layoutparams = new RelativeLayout.LayoutParams(-1, -1);
        this.a = new ImageView(this);
        this.a.setScaleType(ImageView.ScaleType.CENTER_CROP);
        RelativeLayout.LayoutParams layoutparams1 = new RelativeLayout.LayoutParams(-1, -1);
        this.c.addView(this.a, layoutparams1);
        setContentView(this.c, layoutparams);
    }

    private static Animation b() {
        AlphaAnimation animation = new AlphaAnimation(0.0f, 1.0f);
        animation.setInterpolator(new DecelerateInterpolator());
        animation.setDuration(500L);
        AlphaAnimation aplhaanimation = new AlphaAnimation(1.0f, 0.0f);
        aplhaanimation.setInterpolator(new AccelerateInterpolator());
        aplhaanimation.setStartOffset(1500L);
        aplhaanimation.setDuration(500L);
        AnimationSet animationset = new AnimationSet(false);
        animationset.addAnimation(animation);
        animationset.addAnimation(aplhaanimation);
        return animationset;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int index) {
        if (this.d.size() > index) {
            if (!this.b) {
                this.b = true;
                this.a.setImageResource(this.d.get(index).intValue());
                AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
                alphaAnimation.setInterpolator(new DecelerateInterpolator());
                alphaAnimation.setDuration(500L);
                AlphaAnimation alphaAnimation2 = new AlphaAnimation(1.0f, 0.0f);
                alphaAnimation2.setInterpolator(new AccelerateInterpolator());
                alphaAnimation2.setStartOffset(1500L);
                alphaAnimation2.setDuration(500L);
                AnimationSet animationSet = new AnimationSet(false);
                animationSet.addAnimation(alphaAnimation);
                animationSet.addAnimation(alphaAnimation2);
                animationSet.setAnimationListener(new Animation.AnimationListener() { // from class: com.bantuxiaomi.GameSplashActivity.1
                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationEnd(Animation animation) {
                        GameSplashActivity.this.c.setVisibility(4);
                        GameSplashActivity.this.b = false;
                        GameSplashActivity.this.a(index + 1);
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationRepeat(Animation animation) {
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationStart(Animation animation) {
                    }
                });
                this.c.startAnimation(animationSet);
                this.c.setVisibility(0);
                return;
            }
            return;
        }
        onSplashStop();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    private void c() {
        this.c = new RelativeLayout(this);
        this.c.setBackgroundColor(getBackgroundColor());
        this.c.setVisibility(4);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        this.a = new ImageView(this);
        this.a.setScaleType(ImageView.ScaleType.CENTER_CROP);
        this.c.addView(this.a, new RelativeLayout.LayoutParams(-1, -1));
        setContentView(this.c, layoutParams);
        a(0);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        startSplash();
    }
}
