Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m432Z-00030Y-1o
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2021 11:12:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34888)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m432T-0002yL-Pj
 for grub-devel@gnu.org; Thu, 15 Jul 2021 11:12:38 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:58054)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m432R-0000hW-Nd
 for grub-devel@gnu.org; Thu, 15 Jul 2021 11:12:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1626361954;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=B2ReLCepMHb2i5N5GdtvXrh40v1kKbnaaIR356aOPcQ=;
 b=jEJrHTmFQNtsQdU7914uHSUXblFW7P0q/jI1sC1tZhYHql1/1NfRev86MsmeE352Ec18pc
 EGu/GdtNlYDrTECEjDaMYqJYesbKXgg5sDCG6Q6MlUGHRi7MkYIyv+Tt6eeIXMuIR/HpAo
 smpM6ZYx82OiFrrK3Rf4VB2bclqZ00U=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-545-w4PnNEWDPPq5M_slA837pA-1; Thu, 15 Jul 2021 11:12:32 -0400
X-MC-Unique: w4PnNEWDPPq5M_slA837pA-1
Received: by mail-wr1-f70.google.com with SMTP id
 h11-20020adffa8b0000b029013a357d7bdcso3465110wrr.18
 for <grub-devel@gnu.org>; Thu, 15 Jul 2021 08:12:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=B2ReLCepMHb2i5N5GdtvXrh40v1kKbnaaIR356aOPcQ=;
 b=unyAyx0UDWX47AWdUQDnnuqc3onKLkbwgL2lDcisnykvEJ6LG9ufSbf9ndif+S3vp6
 9vc56E3LWwYz+rTrkaWWoFQtOa+3AN6jPaZT2nC8AzNThvkUI+vljG8Z5ceKp7dZiqHG
 UjzPqlG/L2Yu6rpRPAAs7IZgi84MueAq4pvs6v7xzKc/Xz53Od8gFN53shyClmZ3G5IH
 lbvBBIQlmzliENzxcKsbV4rdSY5HxMf4cIZ2gztUc0QAfNuNK7QGO00Kd6OiqweNUK4R
 lf27atd3SlvNphTqy1g9WS1psDPUZxPRaRf7BVLOzs64DZt6/Gyofz6lefqDhWw4H1UL
 nUNw==
X-Gm-Message-State: AOAM532y+rtRH8Yy76G8GAo/9FPSD0VRbbg4z2OW60AMH2sfebLKqjla
 tZWHIWicXbaANuFdMvuo7uL6DR5xOcWtokWnT9i+aleT0DfxOZld0o+c7FbmKU+ZiWNv2ix/4JG
 nHyyq1XLgQHs=
X-Received: by 2002:a5d:6501:: with SMTP id x1mr6142535wru.169.1626361951851; 
 Thu, 15 Jul 2021 08:12:31 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxcXFEAVTVr9wcrcvDwKgvMBfydk6YLpND5Ej02O7g4MbGCTp0OEIkcs24ZRu2QhMdcHeZJJQ==
X-Received: by 2002:a5d:6501:: with SMTP id x1mr6142481wru.169.1626361951526; 
 Thu, 15 Jul 2021 08:12:31 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id v11sm6632664wrs.4.2021.07.15.08.12.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 15 Jul 2021 08:12:31 -0700 (PDT)
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "xnox@ubuntu.com" <xnox@ubuntu.com>, "pjones@redhat.com"
 <pjones@redhat.com>, "leif@nuviainc.com" <leif@nuviainc.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
 <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
 <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
 <VI1PR08MB4477DA99C613EC40D5BE46B998129@VI1PR08MB4477.eurprd08.prod.outlook.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <2f6b9426-43be-8c3d-2b29-9b653ec94e47@redhat.com>
Date: Thu, 15 Jul 2021 17:12:30 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <VI1PR08MB4477DA99C613EC40D5BE46B998129@VI1PR08MB4477.eurprd08.prod.outlook.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.698,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Jul 2021 15:12:38 -0000

On 7/15/21 4:43 PM, Sayanta Pattanayak wrote:
> Hi Javier,
> 
> I tried with your suggested change, but observing Exception as following - 
>

Thanks for testing.

[snip]
 
> 
> Synchronous Exception at 0x00000000F92699DC
> Synchronous Exception at 0x00000000F92699DC

Hmm, I found another bug in the patch since the error was returned inside
the for loop and not after that. So may lead to a NULL pointer dereference
error if not using the --disable-shim-lock option but booting without shim.

[snip]

> 
> Another doubt, should the Image be detected as "UEFI stub kernel", as happened with experimental suggestion by Daniel?
>

I don't think is needed but I'll leave that to Daniel.
 
> One minor addition in your patch, added below.
>

Thanks for that. That happen when I write a patch without even build
testing it....

Can you give it a try to this one now? I built tested this time but
still couldn't test it. I should be able to do that but no earlier
than next week.

From a7c205faef72df4dd6decb114b35b53941c17014 Mon Sep 17 00:00:00 2001
From: Javier Martinez Canillas <javierm@redhat.com>
Date: Thu, 15 Jul 2021 13:08:11 +0200
Subject: [RFC PATCH v2] kern/efi/sb: Allow validation to be done by the UEFI firmware

The shim_lock protocol is used to delegate that PE32+ binaries have been
signed with a trusted key. This is done because GRUB currently lacks the
ability to do the validation itself.

But in certain configurations a user may not want to use shim for this,
and either delegate on a different verifier (i.e: pgp) or just leave it
to the UEFI firmware. The latter can be done if both GRUB and the Linux
kernel have been signed by a key trusted by the UEFI firmware.

There's an grub-mkimage --disable-shim-lock option that could be used to
avoid using he shim_lock protocol and rely on another verifier, but that
will not work for the latter case. Since the lockdown verifier defers it
to another verifier but no verifier validates the Linux kernel images.

To workaround that, let's make the shim_lock verifier always validate a
kernel file type if the --disable-shim-lock option has been enabled.

Reported-by: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---
 grub-core/kern/efi/sb.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index c52ec6226a6..479f4adcba4 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -141,10 +141,19 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 static grub_err_t
 shim_lock_verifier_write (void *context __attribute__ ((unused)), void *buf, grub_size_t size)
 {
+  struct grub_module_header *header;
   grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
 
   if (!sl)
-    return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
+    {
+      /* shim_lock is missing, check if GRUB image is built with --disable-shim-lock. */
+      FOR_MODULES (header)
+        {
+          if (header->type == OBJ_TYPE_DISABLE_SHIM_LOCK)
+            return GRUB_ERR_NONE;
+        }
+      return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
+    }
 
   if (sl->verify (buf, size) != GRUB_EFI_SUCCESS)
     return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad shim signature"));
@@ -162,20 +171,9 @@ struct grub_file_verifier shim_lock_verifier =
 void
 grub_shim_lock_verifier_setup (void)
 {
-  struct grub_module_header *header;
   grub_efi_shim_lock_protocol_t *sl =
     grub_efi_locate_protocol (&shim_lock_guid, 0);
 
-  /* shim_lock is missing, check if GRUB image is built with --disable-shim-lock. */
-  if (!sl)
-    {
-      FOR_MODULES (header)
-	{
-	  if (header->type == OBJ_TYPE_DISABLE_SHIM_LOCK)
-	    return;
-	}
-    }
-
   /* Secure Boot is off. Do not load shim_lock. */
   if (grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
     return;
-- 
2.31.1


