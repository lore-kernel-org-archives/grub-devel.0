Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pDf0u-0007Qu-Mj
	for mharc-grub-devel@gnu.org; Fri, 06 Jan 2023 00:11:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1pDf0t-0007Qg-Fh
 for grub-devel@gnu.org; Fri, 06 Jan 2023 00:11:31 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1pDf0r-0007gM-IC
 for grub-devel@gnu.org; Fri, 06 Jan 2023 00:11:31 -0500
Received: by mail-pl1-x636.google.com with SMTP id w3so639900ply.3
 for <grub-devel@gnu.org>; Thu, 05 Jan 2023 21:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=vxBMsRf0yMD0wucgaQL9PA6zLk0GN1DcSdw0lhZZIQw=;
 b=fiKL5ck7MHkGxCGT18kqOtnADEHio6YLHCaDh3G65hatyS80wUhxPJxaxXRMpp4Yfv
 mT5NzfVk6l0uX3wYyrgti7yolB39wre589Paeo8IviXL+T1BtTJbpW3blvrEcuEFXJ35
 8MVo5IUb+8RC9sTWu8F3QjmGq/Aoer23L1j3EKgKouLbSwnhZwInVDQbjsVj44g9NiL/
 uIfkmlpLDn8PZRi+gm+hKd4dU8fTzD3wONIjPPUntvJBCxpDTTSkb4ZCQTHsVwcydE68
 QIBUz+KTVhZ/Mbohi/k+s7D0Ksy73ucXacepZxMSvG/WNLEHJWSciR1hg55XNgkM/+8u
 O6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vxBMsRf0yMD0wucgaQL9PA6zLk0GN1DcSdw0lhZZIQw=;
 b=cuVok3Yn0C2oguBpY4Y6mDWH4awoT0ESKS137TLdYoCzfViTXWydscXSr1blU3cBuJ
 HbUBNTXg6H4k4xds0dByoZzacFKjVlrYb/iGfLo0bQUUHWif0sm9Fy9oDPzg8gSQ3D6x
 wD+6/2aMMJhoh5/je8Ej6/3fDRrj6OCj3G7Mg9K3xlIU+zcd78sdvAdKmzcHUogE/IdG
 1ff7Ph6as2lbENAoEplctiGiltEPo9/dKx7elOl4spjaofom7zY/SeXc6MRicBNinJrn
 y0FKeOtICH17r1wVRurYzG+jVKYC5vfDAnPodqEECebCVZUyuDITab7Un4eP3T89Egda
 YNHQ==
X-Gm-Message-State: AFqh2kr8mMHDyQ49YM5Yxw72wnH6Qswy62NOZylI2VCqP+0WPCvf3zRn
 S2Tpkp9bl/VJR7YNbhfbp2U9NA==
X-Google-Smtp-Source: AMrXdXvFwn9aR/bsv1lIdRIfvYr01S1P84ZwI1387dBNubd2D4Qj5FsT4uAzMPKLMALm32UO+z06mA==
X-Received: by 2002:a05:6a21:3583:b0:9d:efc0:62 with SMTP id
 az3-20020a056a21358300b0009defc00062mr65457196pzc.10.1672981886767; 
 Thu, 05 Jan 2023 21:11:26 -0800 (PST)
Received: from leoy-yangtze.lan ([152.70.116.104])
 by smtp.gmail.com with ESMTPSA id
 j22-20020a63cf16000000b0047899d0d62csm150959pgg.52.2023.01.05.21.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Jan 2023 21:11:26 -0800 (PST)
Date: Fri, 6 Jan 2023 13:11:21 +0800
From: Leo Yan <leo.yan@linaro.org>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] verifiers: Don't return error for deferred image
Message-ID: <Y7etFB4xVB67VtyN@leoy-yangtze.lan>
References: <20221222111439.2653118-1-leo.yan@linaro.org>
 <824a569a-70db-b5ca-dd8b-b6c1cef0dc67@gmail.com>
 <Y6RMDzLQBpB9Elbc@leoy-yangtze.lan>
 <78bbedae-e96a-4467-5906-571d07c22cc7@gmail.com>
 <Y6lXoHd8oYBeahIF@leoy-yangtze.lan>
 <e96655a1-a3f0-f70e-069f-77b3caa64a0a@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e96655a1-a3f0-f70e-069f-77b3caa64a0a@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=leo.yan@linaro.org; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Jan 2023 05:11:31 -0000

Hi Boyang,

On Fri, Dec 30, 2022 at 08:56:59PM +0800, Zhang Boyang wrote:

[...]

> > > I'd like to ask what kind of image you are trying to boot/execute? If it is
> > > an EFI application, I think you can "chainloader" it and forget U-boot (if
> > > U-boot have no verification in it self).
> > 
> > We want to create a trust of chian:
> > 
> >    firmware -> U-boot -> GRUB -> Linux kernel image / initrd / grub.cfg
> > 
> > Comparing against you mentioned solution which uses shim to verify and
> > load GRUB, we use U-boot to verify and load GRUB.  Therefore, in our
> > implementation we don't use shim verifier for GRUB, and not for later
> > Linux kernel image / initrd / GRUB config files.
> > 
> 
> In my opinion, one problem that shim tries to solve is the so called
> "anti-tivoization" problem in GPLv3 which is used by GRUB2. A user can
> always configure his own shim to allow his own modified GRUB to be executed.
> If your firmware/U-boot doesn't allow user to execute user's modified GRUB,
> there might be a violation of GPLv3. IANAL but I think you might want to
> contact your legal department (if applicable).

Usually law (and license) is about definition and boundary.

Here I am not quite clear what's your meaning for "user", if here "user"
means the developers (or like OEM/OEM, etc), I think this would be fine.
Since we are working on open-sourced solution, which allows developers
to create their own GRUB, in this case, the booting sequence will verify
the signed GRUB, and developers still have chance to update GRUB with
complying with the security mechanism.

If here "user" you mean end users who buy a production, then we still
can allow this user to change GRUB and shim verifier, this would break
the trust of chain and I personally think this is not what we expect.

I am also not a lawyer :)  I will bring up this question internally to
check this aspect, thanks a lot for reminding!

[...]

> > > As a workaround, you can use shim: build shim for you platform and install
> > > GRUB with shim support.
> > > 
> > > You can also submit a fix to --disable-shim-lock (recommended). However it
> > > should be done very carefully. I'm afraid you can't remove the security
> > > measure (i.e. the "verification requested but nobody cares") directly. I
> > > think it is a good idea to add an EFI verifier (like shim verifier), which
> > > use LoadImage() to do verification, and enable it if (and only if)
> > > --disable-shim-lock is specified. You can talk to GRUB maintainers about
> > > your proposal before coding.
> > 
> > Thanks a lot for the suggestion.  As you proposed to add an EFI
> > verifier, this would be a candidate solution we should consider
> > seriously, seems to me, this is a neat way to allow us to hook the
> > verifier in U-boot and GRUB.
> > 
> > However, I found actually we have another choice (though it's not neat
> > but it does work after I did some experiments).  We can enable GRUB's
> > internal verifier 'gpg', thus we can sign grub.cfg / kernel image
> > / initrd with the gpg key and GRUB will use 'gpg' verifier to load
> > these images, please note, we sign these files with detached format so
> > every file has a corresponding signature file with suffix '.sig'.
> > 
> > The tricky thing is the kernel image, since GRUB invokes EFI LoadImage()
> > to load kernel image, and the kernel image has a self-contained
> > signature, so finally the kernel image also will be authenticated by
> > U-boot's EFI service.  This means the kernel image will be
> > authenticated for twice, one is by GRUB's verifier and another is by
> > U-boot's efi_load_image().
> > 
> > At least it's a pragmatic solution for me, I will check internally if we
> > should move forward for using a central place (like U-boot) for all files
> > authentication and it also can simplify the key management.
> > 
> > > The above is what I guess about what's happening. It might be wrong. Please
> > > point out if there is something wrong.
> > 
> > I would like to step back a bit and ask a question: if GRUB doesn't
> > enable any crypto verifier and it runs into grub_verifiers_open(), in
> > current code grub_verifiers_open() prevents to load kernel image.  In
> > this case, here I am confused why we cannot proceed to load kernel
> > image?  Or I want to check with maintainers if this patch is still
> > valid :)
> > 
> 
> I think you can modify your patch to only enable that change if
> "--disable-shim-lock" is specified, thus the behavior of verifier framework
> is only changed in this specific situation.

Even if "--disable-shim-lock" is specified, we still can use other
verifier (pgp or tpm), so we need to consider for this case.

> I think another solution is to change lockdown verifier
> (grub-core/kern/lockdown.c), make it not set the
> GRUB_VERIFY_FLAGS_DEFER_AUTH flag if "--disable-shim-lock" is specified, so
> there is no need to change the verifier framework.

This would introduce coupling between lockdown verifier and
"--disable-shim-lock", essentially we want to skip verification if
GRUB has no any verifier rather than lockdown verifier.  How about
below change:

diff --git a/grub-core/kern/verifiers.c b/grub-core/kern/verifiers.c
index 75d7994cf..2430da482 100644
--- a/grub-core/kern/verifiers.c
+++ b/grub-core/kern/verifiers.c
@@ -84,6 +84,7 @@ grub_verifiers_open (grub_file_t io, enum grub_file_type type)
   grub_file_t ret = 0;
   grub_err_t err;
   int defer = 0;
+  int verifiers_not_lockdown = 0;
 
   grub_dprintf ("verify", "file: %s type: %d\n", io->name, type);
 
@@ -103,6 +104,11 @@ grub_verifiers_open (grub_file_t io, enum grub_file_type type)
       err = ver->init (io, type, &context, &flags);
       if (err)
 	goto fail_noclose;
+
+      /* Count verifiers which is not "lockdown" */
+      if (grub_strcmp(ver->name, "lockdown_verifier"))
+        verifiers_not_lockdown++;
+
       if (flags & GRUB_VERIFY_FLAGS_DEFER_AUTH)
 	{
 	  defer = 1;
@@ -114,7 +120,7 @@ grub_verifiers_open (grub_file_t io, enum grub_file_type type)
 
   if (!ver)
     {
-      if (defer)
+      if (verifiers_not_lockdown && defer)
 	{
 	  grub_error (GRUB_ERR_ACCESS_DENIED,
 		      N_("verification requested but nobody cares: %s"), io->name);

> Nevertheless, both solution introduce fundamental changes, so I think you
> might want to write to maintainers to ask their opinion. :)

Exactly!  It would be appreciate if any maintainers could review above
change and let me know if this is right way to move down.

Thank you for suggestions!

Leo

