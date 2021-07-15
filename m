Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3zWu-0000Ka-3h
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2021 07:27:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48278)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m3zWs-0000KQ-LH
 for grub-devel@gnu.org; Thu, 15 Jul 2021 07:27:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:57647)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m3zWq-0002Hx-8Z
 for grub-devel@gnu.org; Thu, 15 Jul 2021 07:27:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1626348462;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1bJrE6a5u1ejs9nE0d1c2AGzZX0mb5fC3zATyeYjsWU=;
 b=GW2xm8dUqexAFWBQ4YOrtalydeOl4i3ssYF4EPhCJRzFUVzxayBcBuUzus0nrpYNaz1Ztm
 riC5+CzvqAQfymwlCg5UDawS3IvGrFLUfVxcJ5s8AypeNpRDoRMBIN7sgaHaJSiiyGD39k
 Sd/vifKCKY6B4UHZLfYnq1vT6u/NG2c=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-51-rAycGC4bPUOUlVzMBC7Xeg-1; Thu, 15 Jul 2021 07:27:41 -0400
X-MC-Unique: rAycGC4bPUOUlVzMBC7Xeg-1
Received: by mail-wm1-f71.google.com with SMTP id
 z4-20020a7bc1440000b0290228d7e174f1so913956wmi.0
 for <grub-devel@gnu.org>; Thu, 15 Jul 2021 04:27:41 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=1bJrE6a5u1ejs9nE0d1c2AGzZX0mb5fC3zATyeYjsWU=;
 b=AtWTIWGFZgQwil9dEXKxuPV9xbd/IAzSyxbF/QVD5n5QgAY7ik/BeQ/nC2JzkWqfNn
 gZ92dsq7PekOT6MgVxj9wnYbd6FYylp3vjx5HswJCqFtKpkujam0KcwF0TdWYKD5GiRY
 Usfw+5NG/7c7YDMa73ym5RGn99G3zc8XQ+RcU99d2oa1CEXUJf1PxQpYZgaF2wXxQWl7
 8R/Pm4iVZw3tQCTopdnr4SPlbDFhpvnpgbr63hZFHIlsqjKwX2ptxqEe0YUh5vsU1RW4
 ImhltqbZRoX1OiF+YbBCyLhYivE8BTsgSBDbxUPyYocVRz2U6ibyResOapFjuYNVrHxh
 tmoQ==
X-Gm-Message-State: AOAM531jv4GdG2D1VuxfRZYozEwbT9E8PUpC+koDQ6Opucs3A4o4H6iO
 YpYuDDsMmbh35eh7EzYKGkyfpDskga3egFWmbp7tLTc3QM5Bsy+37lBSaut5LuUge+rf+8bZFDm
 +LtjQp1m5rk0=
X-Received: by 2002:adf:de84:: with SMTP id w4mr4962197wrl.104.1626348460469; 
 Thu, 15 Jul 2021 04:27:40 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxJV7Rj7CgkN5XboYX8I/fDJwRyKyW1cFL9+maMhGCEl8hvnmRAzIF4owIj8vDrcLWJWKEDow==
X-Received: by 2002:adf:de84:: with SMTP id w4mr4962177wrl.104.1626348460265; 
 Thu, 15 Jul 2021 04:27:40 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id p8sm6790737wmc.24.2021.07.15.04.27.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 15 Jul 2021 04:27:39 -0700 (PDT)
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
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
Date: Thu, 15 Jul 2021 13:27:38 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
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
X-List-Received-Date: Thu, 15 Jul 2021 11:27:46 -0000

Hello Sayanta,

On 7/15/21 7:26 AM, Sayanta Pattanayak wrote:

[snip]

>>> We understand LoadImage() interface is used in our platform, but if
>>> the error scenario is not expected with LoadImage() interface then we
>>> need further investigation. We are trying to look into it.
>>>

I agree with the assessment made by others that validating using the UEFI
firmware should be a supported configuration if the image is built with
the --disable-shim-lock option.

>>> What can we infer from the change you suggested and that it worked? Do
>>> we need to make certain changes in our platform?
>>
>> The change which I suggested was just a check for my theory. It is not real fix.
>> We have to fix this issue in the GRUB in a different way. This is not your fault.
>> When we have a fix we will ask you for some tests.
> 
> Thanks for the information. Sure, will look forward for the change and further experiments to perform.
> 

Could you please try the following patch? I've not tested it yet but I
think that should make GRUB to support your use case.

From 37157118e237f216866e185e53f8f7d6c9233407 Mon Sep 17 00:00:00 2001
From: Javier Martinez Canillas <javierm@redhat.com>
Date: Thu, 15 Jul 2021 13:08:11 +0200
Subject: [RFC PATCH] kern/efi/sb: Allow validation to be done by the UEFI firmware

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
 grub-core/kern/efi/sb.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index c52ec6226a6..51af1a21546 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -143,8 +143,17 @@ shim_lock_verifier_write (void *context __attribute__ ((unused)), void *buf, gru
 {
   grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
 
+  /* shim_lock is missing, check if GRUB image is built with --disable-shim-lock. */
   if (!sl)
-    return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
+    {
+      FOR_MODULES (header)
+        {
+          if (header->type == OBJ_TYPE_DISABLE_SHIM_LOCK)
+            return GRUB_ERR_NONE;
+
+          return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
+        }
+    }
 
   if (sl->verify (buf, size) != GRUB_EFI_SUCCESS)
     return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad shim signature"));
@@ -166,16 +175,6 @@ grub_shim_lock_verifier_setup (void)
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


