Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klBWH-00063z-C7
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 08:53:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1klBWE-00062V-KB
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:53:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:55374)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1klBWB-0001WM-8a
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:53:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1607089982;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=dkvbiMEMbC+YmLOYwwFhb1cb377wj71NPVyYbUsVx7Y=;
 b=bcKBdkv4qYMJoGYQLeCt6aVvDFuYN0d5KBJ5ki40rtE7HYuUhe/0xCmU6SItnDazLi3fwa
 8/Gn/tAaif1sOsZx8mHB5QoEvJxTvwL0o0jsw5t9o75WSQCNJibs7KTwf1g6SL1d4LzeNW
 oyL7Y0N06d62SndK4eSnChknF6bMdxo=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-562-4rsP33sWOFCBOUkBslHIng-1; Fri, 04 Dec 2020 08:51:41 -0500
X-MC-Unique: 4rsP33sWOFCBOUkBslHIng-1
Received: by mail-wr1-f71.google.com with SMTP id e6so2526384wrx.13
 for <grub-devel@gnu.org>; Fri, 04 Dec 2020 05:51:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:cc:references:from:autocrypt:subject
 :message-id:date:user-agent:mime-version:in-reply-to;
 bh=duVb9qpWfbli/o0RS8ucN8zR06CNd+ly9AlFeKFbeiQ=;
 b=T8Qlqo7/7QP9jvswuonRh7nmINwntrWqytvjdvHZ2yHGYdPFYC3ySc0cKxZjlsTf4k
 3O7YD8sYkfCKUH7UNWZR58OSwdXt6I9yLBKGhzU3/mICVd0RzKJFEztskNIhLIgn0k0D
 YAxJUxEZT5qq9r7u5mYGX4OAxV9o8rIYzeKS5w/t+RyJ8GybIGA2zOJ30NXz+JvX8lkR
 WDJd3cIG3yr8Uegfm2yGNI6JnWaF+GPrGqeTbKV0swNEHXDNrO3fht73KnoxapJFubB7
 P6WlZNt71d3HvXLc62f/T65ho/4Oi8Eu4Wj2MjVkMMWBIjBD1M6lUTtLaQc7KBNCAXyF
 XW3A==
X-Gm-Message-State: AOAM532QUesQ/E1sJiSTPb3Mhod09F0LeMKLJc24CBwZSTXn9leAw1dN
 WiE/lYzQOa+HPTMUgt+teOmRoUOaJFyyDznq6lxLHBLyUsdpKbsJNwKVqvXzMbjrSKaV4swytt9
 6jVjghCowEzA=
X-Received: by 2002:a1c:b4c4:: with SMTP id d187mr4376767wmf.38.1607089900285; 
 Fri, 04 Dec 2020 05:51:40 -0800 (PST)
X-Google-Smtp-Source: ABdhPJx+m5O6MippsAZ0i/TujjqdQZ5M+txGntbtsSZFcl0KA5tntudeNbl6CfV18Vc7XaGt/VcmRQ==
X-Received: by 2002:a1c:b4c4:: with SMTP id d187mr4376749wmf.38.1607089900072; 
 Fri, 04 Dec 2020 05:51:40 -0800 (PST)
Received: from ?IPv6:2a01:e0a:356:53a0:cc42:daba:7ece:9ffd?
 ([2a01:e0a:356:53a0:cc42:daba:7ece:9ffd])
 by smtp.gmail.com with ESMTPSA id r21sm3603311wrc.16.2020.12.04.05.51.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2020 05:51:39 -0800 (PST)
To: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@google.com>
References: <20201106134816.1202249-1-javierm@redhat.com>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
Autocrypt: addr=rmetrich@redhat.com; keydata=
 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
 jO+gPcsSeCldsFo=
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
Message-ID: <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
Date: Fri, 4 Dec 2020 14:51:38 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.4.0
MIME-Version: 1.0
In-Reply-To: <20201106134816.1202249-1-javierm@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="CgztqCqlpdzIgfFIhiDbecSLtprBTV9HC"
Received-SPF: pass client-ip=63.128.21.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.496,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 04 Dec 2020 13:53:06 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CgztqCqlpdzIgfFIhiDbecSLtprBTV9HC
Content-Type: multipart/mixed; boundary="1B3YknzDFKwZA3Vh8KHI81UUsML1ai04O";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@google.com>
Message-ID: <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
References: <20201106134816.1202249-1-javierm@redhat.com>
In-Reply-To: <20201106134816.1202249-1-javierm@redhat.com>

--1B3YknzDFKwZA3Vh8KHI81UUsML1ai04O
Content-Type: multipart/mixed;
 boundary="------------AAEF04664F9EAD106F11B3AA"
Content-Language: fr-FR

This is a multi-part message in MIME format.
--------------AAEF04664F9EAD106F11B3AA
Content-Type: multipart/alternative;
 boundary="------------E7F737FFB2BDECA2246CA6DB"

--------------E7F737FFB2BDECA2246CA6DB
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi,

Testing the proposed patch on my old Asus N53SN in Legacy failed: as=20
soon as at_keyboard is selected, the keys are corrupted and it's=20
impossible to do anything.

Digging into this, it appears that query_mode() returns 2 (so set2 needs=20
to be used), but in fact internally the keycode are the ones expected by=20
set1.

Then I tried always executing the set_scancodes() code querying the=20
driver and it ended up working perfectly: for real set2 was then to be used=
.

Hence the new proposal below (Vladimir please review this, it may be=20
"too dirty"):

commit 5e8d6963c50cd727bfb5614448f9c80743a59de1 (HEAD -> master)
Author: Renaud M=C3=A9trich <rmetrich@redhat.com>
Date:   Thu Dec 3 09:43:21 2020 +0100

     Force using set_scancodes() code querying the driver.
    =20
     This solves issues when query_mode() returns 2 but the driver continue=
s
     to send keycodes suitable for set 1 (seen on a Asus N53SN).
    =20
     Resolves: rhbz#1897587
    =20
     Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>

diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
index 0df54d5..c026034 100644
--- a/grub-core/term/at_keyboard.c
+++ b/grub-core/term/at_keyboard.c
@@ -172,7 +172,14 @@ set_scancodes (void)
        return;
      }
 =20
-#if !USE_SCANCODE_SET
+/*
+ * Code removed: querying the driver seems to be more robust than just que=
rying
+ * the mode being returned. This was tested on both:
+ * - a Lenovo T460s (query_mode() returning 2 and code below working)
+ * - a Asus N53SN (query_mode() returning 2 but code below now working: dr=
iver
+ *   was expecting set1 keycodes)
+ */
+#if 0 && !USE_SCANCODE_SET

Renaud.

On 11/6/20 2:48 PM, Javier Martinez Canillas wrote:
> GRUB has support for both the IBM PC XT (Set 1) and IBM PC AT (Set 2) key
> scan code mappings. But the driver always hardcodes to Set 1, overwriting
> the mode that was queried in the grub_keyboard_controller_init() function=
.
>
> This breaks keyboard mapping on machines whose firmwares are not using th=
e
> Set 1. For example, this is the case in Lenovo P71 and HP Elitebook 8770W
> laptops that report key scan codes using Set 2.
>
> Instead of hardcoding to Set 1, use the value that was queried before.
>
> Reported-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>   grub-core/term/at_keyboard.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
> index 597111077bd..ed2ea0904c1 100644
> --- a/grub-core/term/at_keyboard.c
> +++ b/grub-core/term/at_keyboard.c
> @@ -165,7 +165,7 @@ set_scancodes (void)
>       }
>  =20
>   #if !USE_SCANCODE_SET
> -  ps2_state.current_set =3D 1;
> +  ps2_state.current_set =3D grub_keyboard_orig_set;
>     return;
>   #else
>  =20

--------------E7F737FFB2BDECA2246CA6DB
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF-8=
">
  </head>
  <body>
    <p>Hi,</p>
    <p>Testing the proposed patch on my old Asus N53SN in Legacy failed:
      as soon as at_keyboard is selected, the keys are corrupted and
      it's impossible to do anything.</p>
    <p>Digging into this, it appears that query_mode() returns 2 (so
      set2 needs to be used), but in fact internally the keycode are the
      ones expected by set1.</p>
    <p>Then I tried always executing the set_scancodes() code querying
      the driver and it ended up working perfectly: for real set2 was
      then to be used.</p>
    <p>Hence the new proposal below (Vladimir please review this, it may
      be "too dirty"):</p>
    <pre>commit 5e8d6963c50cd727bfb5614448f9c80743a59de1 (HEAD -&gt; master=
)
Author: Renaud M=C3=A9trich <a class=3D"moz-txt-link-rfc2396E" href=3D"mail=
to:rmetrich@redhat.com">&lt;rmetrich@redhat.com&gt;</a>
Date:   Thu Dec 3 09:43:21 2020 +0100

    Force using set_scancodes() code querying the driver.
   =20
    This solves issues when query_mode() returns 2 but the driver continues
    to send keycodes suitable for set 1 (seen on a Asus N53SN).
   =20
    Resolves: rhbz#1897587
   =20
    Signed-off-by: Renaud M=C3=A9trich <a class=3D"moz-txt-link-rfc2396E" h=
ref=3D"mailto:rmetrich@redhat.com">&lt;rmetrich@redhat.com&gt;</a>

diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
index 0df54d5..c026034 100644
--- a/grub-core/term/at_keyboard.c
+++ b/grub-core/term/at_keyboard.c
@@ -172,7 +172,14 @@ set_scancodes (void)
       return;
     }
=20
-#if !USE_SCANCODE_SET
+/*
+ * Code removed: querying the driver seems to be more robust than just que=
rying
+ * the mode being returned. This was tested on both:
+ * - a Lenovo T460s (query_mode() returning 2 and code below working)
+ * - a Asus N53SN (query_mode() returning 2 but code below now working: dr=
iver
+ *   was expecting set1 keycodes)
+ */
+#if 0 &amp;&amp; !USE_SCANCODE_SET

</pre>
    <p>Renaud.<br>
    </p>
    <div class=3D"moz-cite-prefix">On 11/6/20 2:48 PM, Javier Martinez
      Canillas wrote:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:20201106134816.1202249-1-javierm@redhat.com">
      <pre class=3D"moz-quote-pre" wrap=3D"">GRUB has support for both the =
IBM PC XT (Set 1) and IBM PC AT (Set 2) key
scan code mappings. But the driver always hardcodes to Set 1, overwriting
the mode that was queried in the grub_keyboard_controller_init() function.

This breaks keyboard mapping on machines whose firmwares are not using the
Set 1. For example, this is the case in Lenovo P71 and HP Elitebook 8770W
laptops that report key scan codes using Set 2.

Instead of hardcoding to Set 1, use the value that was queried before.

Reported-by: Renaud M=C3=A9trich <a class=3D"moz-txt-link-rfc2396E" href=3D=
"mailto:rmetrich@redhat.com">&lt;rmetrich@redhat.com&gt;</a>
Signed-off-by: Javier Martinez Canillas <a class=3D"moz-txt-link-rfc2396E" =
href=3D"mailto:javierm@redhat.com">&lt;javierm@redhat.com&gt;</a>
---

 grub-core/term/at_keyboard.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
index 597111077bd..ed2ea0904c1 100644
--- a/grub-core/term/at_keyboard.c
+++ b/grub-core/term/at_keyboard.c
@@ -165,7 +165,7 @@ set_scancodes (void)
     }
=20
 #if !USE_SCANCODE_SET
-  ps2_state.current_set =3D 1;
+  ps2_state.current_set =3D grub_keyboard_orig_set;
   return;
 #else
=20
</pre>
    </blockquote>
  </body>
</html>

--------------E7F737FFB2BDECA2246CA6DB--

--------------AAEF04664F9EAD106F11B3AA
Content-Type: application/pgp-keys;
 name="OpenPGP_0x5D129094FB6E4326.asc"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="OpenPGP_0x5D129094FB6E4326.asc"

-----BEGIN PGP PUBLIC KEY BLOCK-----

xsFNBFia7XUBEACi8XmnmMo9Sr6/bBc76dbYUP71Gn5WYHjHzUe5SD7oM0VKXEdCqY66g/gepmQ=
M
oadXC+P4SN+R0zT7HasoOryYTC2EiJwGX/OBs/Bg/Nx4wW6H0Qm6wST4wP2qFGWOVCm2giCDf5/=
U
zHqLoVGcSRvazEdT0GNPaDOmi1nJrfV50IkbjtJFt+2Bw7Md7GM1B5oROtBPlJo9T4wAz3H+iuW=
O
HjftkWxKWVhoJHUXjKWLAThyBDy2SYtYTesaK1Y9irox6C+Nw01ptXV+ZUifdRnyEzisxny0O6t=
0
EXSgLE842AoaXinZ83R6CS+BLGFR2E6TIA4ll/owum3FkgAT90ggRnOSaJvb0zlfKwiTsgSpZoD=
s
z7O3OiNlEzh9lgXVrOSCjlxebOhjXWPl2E/aM/aCe147nknHY4h1Uxs/TV4R3wN3rwMx+av1/76=
R
c8/uYPgTLMfhBES25MHPjHRHc7/TskwZFWbjSpNFDpGzNPIllYQqcjR5Eqske1Wp8itF4LzJHf2=
D
OF7bxQ99Dc3LhzQpN/nOupmthxasvAG6wdhAyaGYtXCMmcsGUeeBVyMwGtKZDiqqP4skpS4q/hW=
x
/TPF8LKU06cNkMyUft1rQcPdohK1h712JxExlfJkFAqMXUTxtgpuB7h1EYMuoCKuoxrQVYI2PX1=
P
+Z8CW3QacJTuWQARAQABzSVSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+wsF=
/
BBMBAgApBQJYmu11AhsjBQkJZgGABwsJCAcDAgEGFQgCCQoLBBYCAwECHgECF4AACgkQXRKQlPt=
u
QybTWA//Ywaf3SOFGyQhTr7so3SF599zh/xMUR3C+na7npGyXMhIZw7fQOow1eiwiHF1VFn8gg+=
0
DwXb6KojETN4jhDbW7TpM7cc8+IAE9l1x4Km3C52HgT20zdavN+rDCbHLCZoMOJ3u7RaoF6ecvB=
/
O95Q2HvrVQN/ee47CrtsABr3OaEWi3YgBL83yz7bZPS05/RC6A9PJI4kdMnpts4fPvUY/12/MMc=
2
qbxPzb3IiXxVjsfnPuR/BXkjpALBUvaj+OmAlv/eTIbnGsNb3IPHte1TSabeyDG6hfWLGE4y4Br=
u
C8XN0qs+7nsEiEn9rs1gCDSG7uye+7ArRpT72YIoH0gjaWNZ6SGyKd/8gVuYEEgfU3iPg/XpeGr=
T
bghtV36eK95YkpkE7Lx7Qsguu/F7sP7V84V/uxfBK4aYnHnMSBpLGGH13hajw0X3I6gstMKHXME=
L
LGfUcFeO/semNBoFUyQO8OOp3pcisa/QNgltPyyFUmhR9IzgtVkMwX14dM+KZjARWYdRZ3NbiJn=
H
2zhjr7IQq9jUBhoBAPFCkcjZvu5kI8gW30RXGZgZ0C44iUs2GDhIpV86FHA1Or4rmfNcPFdOQeR=
i
ZvEB8nhVQ2dW0w7M6tRbRhRI8wHZ1/+ZxrCUZS4TwKN6I+b+l8e6/iCM8R3mltEpUaGSUZbZ8nU=
L
h8ToO+LOwU0EWJrtdQEQAL4cYVFu9iezGtaTIT928s4tq5E8Jqqr8LSzqOlgQqsRaq5bn+yV/u9=
o
C7xB+eteumxlo8cK56NypnBKdwtMEi9WiLJxr9QSUmZvYYVwX54zqwaZiqgv17kcKR46/OqPque=
o
/KS1RWd1NF5fTFupn0fGanC+gaHtG3BTFDC04izDZXkrZAmblRq2yW216baXd4+46gN4fLGpx9U=
B
MVZL5rgLx8edi9UclzJo9jHjFR7JVku+lIPYnfJsRZV89u87waWZTWzvzDGxCKposAiKwukVXBY=
c
Wws18SbxJeoTEGniskZV7nlTcEMo35UDSigwcuFS3M6S/MGYOSaPE/b/Yfc1zpIrXYuNhBBxnfp=
k
jhv1GZ+rxO4t1hxdCaD69Kh69Qa+s8YZFTAcWEb1z4reeoelXTZKPu5R87Pbc5HH4wA33PMRyoU=
F
PUQNVfXx2Y35XuhcoNCg3gJlXlA2qIackkt9qcn9Xj7s2uhEUCiROLNV8M3N9lmDdDF79mumy94=
y
folLNw9IaVv9lC6OKAv1Y5/7FUoetfES0tQ1V2fi+BIh2bDM6X2tglGCiJ4cU0kQu2YTMILBogE=
6
WES81sVSrkrWFFaJX0fBF7DZhNzmjALy6HtB2oahXRAlCmlsWp5nuPiXwWJwnS4QkU7Y43r1oHY=
e
WAmElJfz4nQVPwnatY7RABEBAAHCwWUEGAECAA8FAlia7XUCGwwFCQlmAYAACgkQXRKQlPtuQya=
F
ug/+LmeRONqrcUw7a1285XbSirEBmYnwVHPFRO1awMrrTxT/0IZSbDzqQzl/c4nJq9ZEc2bf5c6=
u
ZYPYfKyfp2Ag4iR+W6UmEBgW3mGLR+MozO8OprSxx9A02K3RYVKn7PzoySABpONGuEtLAemYaEA=
s
KmF56A+bzRuNNF6ABUHl79vXw1drIAJv1X706uNhC2etxzh/qFPbyBtREW2sYwRcXu7XYVL3PDA=
C
D+YsG+WChoc8l4FtmHPO9oAOwCQg5N0awQMkcA7I3/X5k6mz97+lEPYM6i9on/gEluMU5TV3y5F=
b
lYggP3RbIPQNsfPgtsPV1tuSUfPREkDva1guxK//dkPzqzRqQlqhhIXjZ8Tlc+tN7Uowd0QHl4k=
i
6u4HPlB4+vQ3+NjoFAyzG4BXU/KCr6fQiK8wd2mjj6YkTIw/gpeKvNhQRG9GmPj4Vfc3GprUG3W=
+
tOIJRCzev3iZ/MU2QF+RDo9/tk1p/V1ZH/4Dqz6pvf26gI66vDIeg99z4o5nr/Uk+rFYfpLiHXU=
2
HrA+dp6YWlztXkWJowuYiXgA38RXiSBHdCX69BQiqvuACA+LvtzKMg70dTELNrSV8HJ7ESo5LBR=
X
MfWpwjrCn5rS2K4QXcnk1OX8WViNdVnABp/DW3082aHO6YD+BwG0BRB8+PgJWwNLjO+gPcsSeCl=
d
sFo=3D
=3DsjJ0
-----END PGP PUBLIC KEY BLOCK-----

--------------AAEF04664F9EAD106F11B3AA--

--1B3YknzDFKwZA3Vh8KHI81UUsML1ai04O--

--CgztqCqlpdzIgfFIhiDbecSLtprBTV9HC
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAl/KPuoFAwAAAAAACgkQXRKQlPtuQyaW
VA//d1LgU4PxTeI7WlXbiF9UngFN9n9inNTGODUEvUrPte2gvxq2DquYGyAmUECjaLUFMK4eNung
RqNjkM/MNDSHHCegQXIDKQthFMVT5NNryxgbmOvAgXYpRUP5sBW54fTCggPy2Jqvjq96F2A+AhOX
AQZ4aCEczn5QFklS+mVdYHsi5r3g/N7DaZtG0TGyZ2iRSEtqeGbJec70WQ4Tw3z3U8w5ibCCptM/
R27Kt/gSKoHf8/deGs7t5wf8veFff+2pz+kxRu/oID2yJOBXTRU68q/zLVb5Q/VqOVJKhQP4/oUB
AjDeUkX8d8zLQDiaRJwRPxZ0Pkf4Z7vU5R6+eCJQDgX2TPYvbQAflva0PjiWg/DTUc8lQyOyb+ZS
LiEdnv8lhYzEf/zfZJBTkR0GVaLqZgVQkpM8Zso7Knf3CfgYgby9dTbIkrR78GzfAjDUFNCUVnN1
Z3DmVtvMsQTEjN0Du/j0YH0fz+aD70gSlX7oCkEkqFpwLL6p+uCTbR8U4SxgfAYGldnqfCx8gJav
Bepns21uSrQHdOYp80pLleAnamchnnemoUxyprUWK6QjC5RnenfKMdfKVWMHRj1HV5l3RclSFF/V
lQZb/3Cqu3BD9RCC5ZScYORCFUaPjWtoaOUA5AczI2Vv/pXzr+sU1AmiHo1qJpqCrf2x/Cbs2JNH
OoI=
=nQNk
-----END PGP SIGNATURE-----

--CgztqCqlpdzIgfFIhiDbecSLtprBTV9HC--


