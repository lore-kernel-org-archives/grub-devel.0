Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kxsK7-0005Lp-05
	for mharc-grub-devel@gnu.org; Fri, 08 Jan 2021 09:01:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50496)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1kxsK5-0005K9-Ag
 for grub-devel@gnu.org; Fri, 08 Jan 2021 09:01:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:43725)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1kxsK1-0002kq-CI
 for grub-devel@gnu.org; Fri, 08 Jan 2021 09:01:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1610114452;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=o9CR6rVxAHRr0w/tl/16BSGig14EdR4z9PtU0qh6amY=;
 b=iBQSVrtcc8mQ3emzb2kCmlL3fWadiCHuZZ+ZDVfd1O1CL3jMYI51kJRmfUW9mXxOCs8Seh
 h8Jg8XTSAKcivPF7BSHsUV0dWPzX+osjhM90LRwnV0fLqwKgiM5IgRU8yFaP7HK1DrRL+u
 xFuXHWv2o2Bs0at9EzNST6luP8xRnS4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-306-wJ2skirnOWW1m1HG9UdsvQ-1; Fri, 08 Jan 2021 09:00:48 -0500
X-MC-Unique: wJ2skirnOWW1m1HG9UdsvQ-1
Received: by mail-wm1-f71.google.com with SMTP id z12so3240298wmf.9
 for <grub-devel@gnu.org>; Fri, 08 Jan 2021 06:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:from:to:cc:references:message-id:date
 :user-agent:mime-version:in-reply-to;
 bh=L7vowMPQt8WgkalyrqXGuIIYU8UR+0EOmLHpB2tsObU=;
 b=rCKyH4VrJUiOtH4seVnbTY6CYEBnHQohvf/2ZSzht0DiRB0w5XQmeEZDDSKs4B4hq0
 hH+QmnqZP++VeFDzgkcaY5COCDErcwnEicz3bdDhPaogEL37kBO1iyL7EUXnFbkSOYnn
 b9zMJUwfBuLQeNjX8TBUS5SYKR1OnapJnS4BT+EYNeQDScHy+UIq0bnyMVQL146TyRGG
 +Tkbk+JnCs+fYoadQhq/8eV4+JprzwH498lfXeVW/rnuDa9TXyEgvActb9yj1bD2yFIr
 R1RKDtSJjL+3dfsOt08aaYs/pBTXUYhtB5nHmZkcQFs0ludXdxJyeNRAASQ+zTLcsA/z
 EsFw==
X-Gm-Message-State: AOAM532bq+nYDjWMaA8upj6FvNAPzxxEABGP8TGVgAeA5+F0Nb/RFzbC
 ujlNISae4Z16vqJF3LErHfxOusVU04hTOHgG10YJtREcisCkjRi2eB2VDTdwsLl1SxFzQMXgTSJ
 EcVjxXn5vFbY=
X-Received: by 2002:a1c:f70f:: with SMTP id v15mr3103976wmh.38.1610114447421; 
 Fri, 08 Jan 2021 06:00:47 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxyFfDwGmvmiEDrRzyHbwXnzHgpInKO4o17JdfMmry7vZIEsZCEPslXw5BlnYqu7bsGKP9ODA==
X-Received: by 2002:a1c:f70f:: with SMTP id v15mr3103952wmh.38.1610114447103; 
 Fri, 08 Jan 2021 06:00:47 -0800 (PST)
Received: from ?IPv6:2a01:e0a:356:53a0:cc42:daba:7ece:9ffd?
 ([2a01:e0a:356:53a0:cc42:daba:7ece:9ffd])
 by smtp.gmail.com with ESMTPSA id a12sm14494494wrh.71.2021.01.08.06.00.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 08 Jan 2021 06:00:46 -0800 (PST)
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Javier Martinez Canillas <javierm@redhat.com>
References: <20201106134816.1202249-1-javierm@redhat.com>
 <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
 <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
 <d2a7ae89-3508-6aa9-bb39-2f3cd6c4aeba@redhat.com>
Message-ID: <7c38b67b-800e-5072-3b4a-994dd944b9eb@redhat.com>
Date: Fri, 8 Jan 2021 15:00:45 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
MIME-Version: 1.0
In-Reply-To: <d2a7ae89-3508-6aa9-bb39-2f3cd6c4aeba@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="jLcVYz5xny9l4Wzr6vOordvXirdVMVRXo"
Received-SPF: pass client-ip=63.128.21.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.247,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.241, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_DOTEDU=1.109 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 08 Jan 2021 14:01:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--jLcVYz5xny9l4Wzr6vOordvXirdVMVRXo
Content-Type: multipart/mixed; boundary="aUujNgizV2N6PLxXHaWpspar9W0jhbpqr";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <7c38b67b-800e-5072-3b4a-994dd944b9eb@redhat.com>
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
References: <20201106134816.1202249-1-javierm@redhat.com>
 <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
 <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
 <d2a7ae89-3508-6aa9-bb39-2f3cd6c4aeba@redhat.com>
In-Reply-To: <d2a7ae89-3508-6aa9-bb39-2f3cd6c4aeba@redhat.com>

--aUujNgizV2N6PLxXHaWpspar9W0jhbpqr
Content-Type: multipart/mixed;
 boundary="------------66D5D57B08C1273617BB282B"
Content-Language: fr-FR

This is a multi-part message in MIME format.
--------------66D5D57B08C1273617BB282B
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hello,

It appears that the proposal works fine on all systems I could test=20
except one: a HP DL380p Gen 8.

On that system, querying the set fails: the ACK bytes in write_mode(0)=20
work perfectly, but then 0xFE ("NACK") is read, as if the keyboard=20
didn't want to send back the set in use.

Hence, query_mode() returns 0, causing set1 to be used, but=20
unfortunately the system expects set2 to be used.

I tried using the "resend" command, but nothing helps.

I'm hence proposing a fallback solution for this kind of hardware where=20
the admin can add a "at_keyboard_fallback_set" environment variable in=20
grub.cfg that would end using a specific set if query_mode() fails.

See proposed patch in attachment.

Renaud.

On 12/14/20 5:47 PM, Renaud M=C3=A9trich wrote:
> Hi Vladimir,
>
> Thanks for the hint, this was obvious now.
>
> Please find attached the new patch which definitely fixes the issue.
>
> It has been tested on various hardware (see git commit details).
>
> In a nutshell the solution is to stick to set 1 if controller is in=20
> Translate mode, and use set X otherwise, X being the queried mode.
>
> Additionally, in controller_fini, nothing has to be restored, since=20
> nothing was changed. This fixes an issue when switching between=20
> at_keyboard, console, and at_keyboard again, in case queried set is=20
> not the actual used set.
>
> Renaud.
>
> On 12/11/20 3:08 PM, Vladimir 'phcoder' Serbinenko wrote:
>> On Fri, Dec 4, 2020 at 5:53 AM Renaud M=C3=A9trich <rmetrich@redhat.com>=
=20
>> wrote:
>>> Hi,
>>>
>>> Testing the proposed patch on my old Asus N53SN in Legacy failed: as=20
>>> soon as at_keyboard is selected, the keys are corrupted and it's=20
>>> impossible to do anything.
>>>
>>> Digging into this, it appears that query_mode() returns 2 (so set2=20
>>> needs to be used), but in fact internally the keycode are the ones=20
>>> expected by set1.
>> This is because the patch doesn't take into account that controller is
>> in "translate" mode.
>> @Javier Martinez Canillas : Can you make your patch check whether
>> KEYBOARD_AT_TRANSLATE is set ?
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

--------------66D5D57B08C1273617BB282B
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-at_keyboard-New-at_keyboard_fallback_set-environment.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename*0="0001-at_keyboard-New-at_keyboard_fallback_set-environment.pa";
 filename*1="tch"

From baa977fa82ca10e60ad9e344e9383f42d08b13cb Mon Sep 17 00:00:00 2001
From: =3D?UTF-8?q?Renaud=3D20M=3DC3=3DA9trich?=3D <rmetrich@redhat.com>
Date: Fri, 18 Dec 2020 15:39:26 +0100
Subject: [PATCH] at_keyboard: New 'at_keyboard_fallback_set' environment
 variable to force the set manually upon query_mode() failing
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit

This seems required with HP DL380p Gen 8 systems.
Indeed, with this system, we can see the following sequence:

1. controller is queried to get current configuration (returns 0x30 which i=
s quite standard)
2. controller is queried to get the current keyboard set in used, using cod=
e 0xf0 (first part)
3. controller answers with 0xfa which means "ACK" (=3D=3D ok)
4. then we send "0" to tell "we want to know which set your are supporting"
5. controller answers with 0xfa ("ACK")
6. controller should then give us 1, 2, 3 or 0x43, 0x41, 0x3f, but here it =
gives us 0xfe which means "NACK"

Since there seems no way to determine the current set, and in fact the
controller expects set2 to be used, we need to rely on an environment
variable.
Everything has been tested on this system: using 0xFE (resend command),
making sure we wait for ACK in the 2 steps "write_mode", etc.

Below is litterature I used to come up with "there is no other
solution":
- https://wiki.osdev.org/%228042%22_PS/2_Controller
- http://www-ug.eecg.toronto.edu/msl/nios_devices/datasheets/PS2%20Keyboard=
%20Protocol.htm
- http://www.s100computers.com/My%20System%20Pages/MSDOS%20Board/PC%20Keybo=
ard.pdf

Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
---
 grub-core/term/at_keyboard.c | 127 ++++++++++++++++++++++++++++-------
 1 file changed, 101 insertions(+), 26 deletions(-)

diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
index 260143826..51e14419a 100644
--- a/grub-core/term/at_keyboard.c
+++ b/grub-core/term/at_keyboard.c
@@ -31,6 +31,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 static grub_uint8_t grub_keyboard_controller_orig;
 static grub_uint8_t grub_keyboard_orig_set;
 struct grub_ps2_state ps2_state;
+static int fallback_set;
=20
 static int ping_sent;
=20
@@ -76,6 +77,8 @@ at_command (grub_uint8_t data)
 =09break;
       return 0;
     }
+  if (i =3D=3D GRUB_AT_TRIES)
+    grub_dprintf ("atkeyb", "at_command() timed out! (stopped after %d tri=
es)\n", i);
   return (i !=3D GRUB_AT_TRIES);
 }
=20
@@ -105,6 +108,21 @@ grub_keyboard_controller_read (void)
=20
 #endif
=20
+static int
+resend_last_result (void)
+{
+  grub_uint8_t ret;
+  keyboard_controller_wait_until_ready ();
+  grub_dprintf ("atkeyb", "resend_last_result: sending 0xfe\n");
+  grub_outb (0xfe, KEYBOARD_REG_DATA);
+  ret =3D wait_ack ();
+  grub_dprintf ("atkeyb", "resend_last_result: wait_ack() returned 0x%x\n"=
, ret);
+  keyboard_controller_wait_until_ready ();
+  ret =3D grub_inb (KEYBOARD_REG_DATA);
+  grub_dprintf ("atkeyb", "resend_last_result: read 0x%x from controller\n=
", ret);
+  return ret;
+}
+
 static int
 write_mode (int mode)
 {
@@ -113,11 +131,17 @@ write_mode (int mode)
     {
       grub_uint8_t ack;
       keyboard_controller_wait_until_ready ();
+      grub_dprintf ("atkeyb", "write_mode: sending 0xf0\n");
       grub_outb (0xf0, KEYBOARD_REG_DATA);
+      ack =3D wait_ack ();
+      grub_dprintf ("atkeyb", "write_mode: wait_ack() returned 0x%x\n", ac=
k);
+      if (ack !=3D GRUB_AT_ACK)
+=09continue;
       keyboard_controller_wait_until_ready ();
+      grub_dprintf ("atkeyb", "write_mode: sending mode %d\n", mode);
       grub_outb (mode, KEYBOARD_REG_DATA);
-      keyboard_controller_wait_until_ready ();
       ack =3D wait_ack ();
+      grub_dprintf ("atkeyb", "write_mode: wait_ack() returned 0x%x\n", ac=
k);
       if (ack =3D=3D GRUB_AT_NACK)
 =09continue;
       if (ack =3D=3D GRUB_AT_ACK)
@@ -125,6 +149,9 @@ write_mode (int mode)
       return 0;
     }
=20
+  if (i =3D=3D GRUB_AT_TRIES)
+    grub_dprintf ("atkeyb", "write_mode() timed out! (stopped after %d tri=
es)\n", i);
+
   return (i !=3D GRUB_AT_TRIES);
 }
=20
@@ -132,31 +159,66 @@ static int
 query_mode (void)
 {
   grub_uint8_t ret;
+  grub_uint64_t endtime;
+  unsigned i;
   int e;
+  char *envvar;
=20
-  e =3D write_mode (0);
-  if (!e) {
-    grub_dprintf("atkeyb", "query_mode: write_mode(0) failed\n");
-    return 0;
-  }
+  for (i =3D 0; i < GRUB_AT_TRIES; i++) {
+    grub_dprintf ("atkeyb", "query_mode: sending command to controller\n")=
;
+    e =3D write_mode (0);
+    if (!e) {
+      grub_dprintf ("atkeyb", "query_mode: write_mode(0) failed\n");
+      return 0;
+    }
=20
-  do {
-    keyboard_controller_wait_until_ready ();
-    ret =3D grub_inb (KEYBOARD_REG_DATA);
-  } while (ret =3D=3D GRUB_AT_ACK);
-  /* QEMU translates the set even in no-translate mode.  */
-  if (ret =3D=3D 0x43 || ret =3D=3D 1) {
-    grub_dprintf("atkeyb", "query_mode: returning 1 (ret=3D0x%x)\n", ret);
-    return 1;
-  }
-  if (ret =3D=3D 0x41 || ret =3D=3D 2) {
-    grub_dprintf("atkeyb", "query_mode: returning 2 (ret=3D0x%x)\n", ret);
-    return 2;
+    endtime =3D grub_get_time_ms () + 20;
+    do {
+      keyboard_controller_wait_until_ready ();
+      ret =3D grub_inb (KEYBOARD_REG_DATA);
+      grub_dprintf ("atkeyb", "query_mode/loop: read 0x%x from controller\=
n", ret);
+    } while ((ret =3D=3D GRUB_AT_ACK || ret =3D=3D GRUB_AT_NACK) && grub_g=
et_time_ms () < endtime);
+    if (ret =3D=3D 0xfe) {
+      grub_dprintf ("atkeyb", "query_mode: asking controller to resend las=
t result\n");
+      ret =3D resend_last_result();
+      grub_dprintf ("atkeyb", "query_mode: read 0x%x from controller\n", r=
et);
+    }
+    /* QEMU translates the set even in no-translate mode.  */
+    if (ret =3D=3D 0x43 || ret =3D=3D 1) {
+      grub_dprintf ("atkeyb", "query_mode: controller returned 0x%x, retur=
ning 1\n", ret);
+      return 1;
+    }
+    if (ret =3D=3D 0x41 || ret =3D=3D 2) {
+      grub_dprintf ("atkeyb", "query_mode: controller returned 0x%x, retur=
ning 2\n", ret);
+      return 2;
+    }
+    if (ret =3D=3D 0x3f || ret =3D=3D 3) {
+      grub_dprintf ("atkeyb", "query_mode: controller returned 0x%x, retur=
ning 3\n", ret);
+      return 3;
+    }
+    grub_dprintf ("atkeyb", "query_mode: controller returned unexpected va=
lue 0x%x, retrying\n", ret);
   }
-  if (ret =3D=3D 0x3f || ret =3D=3D 3) {
-    grub_dprintf("atkeyb", "query_mode: returning 3 (ret=3D0x%x)\n", ret);
-    return 3;
+
+  /*
+   * Falling here means we tried querying and the controller returned some=
thing
+   * we don't understand, try to use 'at_keyboard_fallback_set' if it exis=
ts,
+   * otherwise return 0.
+   */
+  envvar =3D grub_env_get ("at_keyboard_fallback_set");
+  if (envvar) {
+    fallback_set =3D grub_strtoul (envvar, 0, 10);
+    if ((grub_errno) || (fallback_set < 1) || (fallback_set > 3)) {
+      grub_dprintf ("atkeyb", "WARNING: ignoring unexpected value '%s' for=
 '%s' variable\n",
+=09=09    envvar, "at_keyboard_fallback_set");
+      fallback_set =3D 0;
+    } else {
+      grub_dprintf ("atkeyb", "query_mode: '%s' specified in environment, =
returning %d\n",
+=09=09    "at_keyboard_fallback_set", fallback_set);
+    }
+    return fallback_set;
   }
+  grub_dprintf ("atkeyb", "WARNING: no '%s' specified in environment, retu=
rning 0\n",
+=09=09"at_keyboard_fallback_set");
   return 0;
 }
=20
@@ -165,14 +227,25 @@ set_scancodes (void)
 {
   /* You must have visited computer museum. Keyboard without scancode set
      knowledge. Assume XT. */
-  if (!grub_keyboard_orig_set)
-    {
-      grub_dprintf ("atkeyb", "No sets support assumed\n");
-      ps2_state.current_set =3D 1;
+  if (!grub_keyboard_orig_set) {
+    if (fallback_set) {
+      grub_dprintf ("atkeyb", "No sets support assumed but set forced to %=
d\n", fallback_set);
+      ps2_state.current_set =3D fallback_set;
       return;
     }
+    grub_dprintf ("atkeyb", "No sets support assumed, forcing to set 1\n")=
;
+    ps2_state.current_set =3D 1;
+    return;
+  }
=20
 #if !USE_SCANCODE_SET
+  if (fallback_set) {
+    grub_dprintf ("atkeyb", "queried set is %d but set forced to %d\n",
+=09=09  grub_keyboard_orig_set, fallback_set);
+    ps2_state.current_set =3D fallback_set;
+    return;
+  }
+
   if ((grub_keyboard_controller_orig & KEYBOARD_AT_TRANSLATE) =3D=3D KEYBO=
ARD_AT_TRANSLATE) {
     grub_dprintf ("atkeyb", "queried set is %d but keyboard in Translate m=
ode, so actually in set 1\n", grub_keyboard_orig_set);
     ps2_state.current_set =3D 1;
@@ -229,6 +302,7 @@ grub_at_keyboard_is_alive (void)
=20
   if (KEYBOARD_COMMAND_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))
     {
+      grub_dprintf ("atkeyb", "grub_at_keyboard_is_alive: controller mode =
before self-test: 0x%x\n", grub_keyboard_controller_read());
       grub_outb (0xaa, KEYBOARD_REG_STATUS);
       ping_sent =3D 1;
     }
@@ -261,6 +335,7 @@ grub_at_keyboard_getkey (struct grub_term_input *term _=
_attribute__ ((unused)))
 static void
 grub_keyboard_controller_init (void)
 {
+  grub_dprintf ("atkeyb", "initializing the controller\n");
   ps2_state.at_keyboard_status =3D 0;
   /* Drain input buffer. */
   while (1)
@@ -282,6 +357,7 @@ grub_keyboard_controller_init (void)
   grub_keyboard_controller_orig =3D grub_keyboard_controller_read ();
   grub_dprintf ("atkeyb", "grub_keyboard_controller_orig =3D 0x%x\n", grub=
_keyboard_controller_orig);
   grub_keyboard_orig_set =3D query_mode ();
+  grub_dprintf ("atkeyb", "grub_keyboard_orig_set =3D %d\n", grub_keyboard=
_orig_set);
 #endif
   set_scancodes ();
   keyboard_controller_led (ps2_state.led_status);
@@ -329,7 +405,6 @@ grub_at_restore_hw (void)
   return GRUB_ERR_NONE;
 }
=20
-
 static struct grub_term_input grub_at_keyboard_term =3D
   {
     .name =3D "at_keyboard",
--=20
2.29.2


--------------66D5D57B08C1273617BB282B--

--aUujNgizV2N6PLxXHaWpspar9W0jhbpqr--

--jLcVYz5xny9l4Wzr6vOordvXirdVMVRXo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAl/4ZY0FAwAAAAAACgkQXRKQlPtuQyYZ
4w/+KvVYo6YTgr+GC0mQHNtJIJAsRMs7z3TGOGPkMscrKyaejlr2d7RBvz+bE2h1Djsu0wjBSqyy
BZKbFdDBFFTbftsCFIUAKfMTTLE8NF0cxJ+ffrisa1hBfGIrZU+H5x+XXhUGcZl2Er6A+FdBWzpa
7lknD7skGTSYt+LmYkg3H7HSy1ez90LkGlZxka7+um9N0xZaRH1jstgs7KeJjsMPYS9zuAWiqVjL
cjJyw0hpEGUnhEFuEwPRvH1X33qXiJIOITw5DSwYTBPxvjmrrxlxDvw6eD+7qBg216bXsmnWtODs
yEthyxQDTVHmbtjpzsmj2ovV7oxzp0OFtgC06K2sXyypvs8h+hCoQZjweErcSeCYP94aSJVKAGfK
09qHW7Ameg5yufUOnmyBS92Pu4OlH2Rzv1XAtF0XLBBP5z3bzW44N29MAcbS+Q6qQOqwgZ8P2jSQ
IJX/Pw7XFMAH29lH8W2wExuWrSMTjSM4JK7F1iRoU8HtQSOlsLY/JqP5vmI/xKWAZdcFcEPSgWNz
1UbYI+htJLAg2Uw5SV5twKTy2b5mOsx/GuRfDoElfGceUZ5GbAlbco1Z0MxANWyb666mFFSo5FP7
JdoQXpVHagoJCTP7c59RVN2BugLOk7CPwo/uUZlraEJsu67ndmh34dAdy3n5xMvO0OQdIZWSw4hF
uDk=
=7naU
-----END PGP SIGNATURE-----

--jLcVYz5xny9l4Wzr6vOordvXirdVMVRXo--


