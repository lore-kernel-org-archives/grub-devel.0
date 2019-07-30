Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hsQxo-0008Sk-7q
	for mharc-grub-devel@gnu.org; Tue, 30 Jul 2019 08:10:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60592)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <matorola@gmail.com>) id 1hsQxm-0008Sd-CS
 for grub-devel@gnu.org; Tue, 30 Jul 2019 08:10:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <matorola@gmail.com>) id 1hsQxl-0003Zb-DR
 for grub-devel@gnu.org; Tue, 30 Jul 2019 08:10:42 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:37203)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <matorola@gmail.com>) id 1hsQxl-0003ZK-6i
 for grub-devel@gnu.org; Tue, 30 Jul 2019 08:10:41 -0400
Received: by mail-ed1-x543.google.com with SMTP id w13so62382456eds.4
 for <grub-devel@gnu.org>; Tue, 30 Jul 2019 05:10:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=Zj9KrhlODtfGAqSNVenAePQljn2t1eVyU3D2n5+E/JI=;
 b=tum7JgzXO3tK2XsIV9593dePgYGk6JI2vkGRiyLbvVJk9IPow0Z/BnTKUYr3NDI8J2
 6f45Oe87eE0P2D7DNAPqb54mC1fKceDqXMdmT8DwhDErc97FBHK1eHNA5zfIIz7bQh7Q
 IFpHxcjpyioveoPFiE3n5rz9uwIduoCZBZigXcGtHpQ6jyqU4atiutk8b0nbpNjcjla1
 QcPGYJWzGA3Yq+oece+OCi99QZ+sjr+Ay+hw/tu2JeO7n3z8BTYJI4WLf++5oI6Y+wgB
 ntrOJpxqiRcdnCyep7GDm/3QsTGmotBmf8I7oD5ilqNGmyz7uuapqCrvsRlWZ87l79MR
 fBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=Zj9KrhlODtfGAqSNVenAePQljn2t1eVyU3D2n5+E/JI=;
 b=KZVJWL5HkfIM740af1VXbjINqpwM1StXC86QvcwnGKaHsXJZ2O2e2DVrKH6qE+rKKz
 Fa3WBtLAOfpNxnMbZbfPrmD9z7LjmXv42vXcErCMkHDgPiZSMy9N7pv6/3R87XNbfuwj
 dlJQ5O8iS4e+Ju4itZzFKu4FkJOcVZtY4y3MEvyiLV+LdE/IGfzL06lk/cUihR6v4RJi
 JRzh1Nz7Yg5PiCkaPHVj8O2jcSW36jdt8XomH6Homaeyc+sQT+q3CVu6OV4RBhqQA0FT
 NdY3BawMT8aQOY2scvwE0VlY76w5anostL0dz+ouIb3Eje/HXBXCkZS6HpszxLzU2C1u
 0uFg==
X-Gm-Message-State: APjAAAWvw23Y4GSVWuaPqUN4E3fndzky+Kz4j6cF91Nze59UumUPgeVz
 y8DDpo8uARhi7Rt+Qi9lD/JOSPHmABVrog0bo4Q=
X-Google-Smtp-Source: APXvYqwMH/s0kd413Ty/l5TlZ39mkrpYn/OUKHgwte3qNCj8W5FFAHIdT9ixkpb/ujs+iBrFT3q31KmddEt4DI/lcPs=
X-Received: by 2002:a17:906:4bcb:: with SMTP id
 x11mr90262365ejv.1.1564488640008; 
 Tue, 30 Jul 2019 05:10:40 -0700 (PDT)
MIME-Version: 1.0
References: <20190730081105.GA19472@yogzotot>
 <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
In-Reply-To: <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
From: Anatoly Pugachev <matorola@gmail.com>
Date: Tue, 30 Jul 2019 15:10:29 +0300
Message-ID: <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
Subject: Re: [PATCH] Don't run f2fs test on systems with PAGE_SIZE > 4KB
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a4b345058ee4e54b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Tue, 30 Jul 2019 12:10:43 -0000

--000000000000a4b345058ee4e54b
Content-Type: text/plain; charset="UTF-8"

On Tue, Jul 30, 2019 at 1:00 PM John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
> On 7/30/19 10:11 AM, Anatoly Pugachev wrote:
> > don't run f2fs test on systems with PAGE_SIZE > 4096 bytes.
> > Since f2fs is not supported on this systems (can't mount f2fs filesystem).
>
> Some spelling fixes and re-phrasing suggestion:
>
> > Don't run f2fs tests on systems with PAGE_SIZE > 4096 bytes since f2fs
> > is not supported on these systems and mounting a f2fs filesystems fails.
>
> And:
>
> +PAGE_SIZE=$(getconf PAGE_SIZE)
> +F2FS_BLKSIZE=4096
> +if [ $PAGE_SIZE > $F2FS_BLKSIZE ]; then
> + printf "F2FS not supported on PAGE_SIZE(%d) != %d\n" $PAGE_SIZE $F2FS_BLKSIZE
>           ^^^^
>   I would write "f2fs" in lower case here for consistency with the rest of the script.
>
> + exit 77
> +fi

Adrian,

thanks. Attached v2 patch.

--000000000000a4b345058ee4e54b
Content-Type: application/x-patch; 
	name="0001-Don-t-run-f2fs-tests-on-systems-with-PAGE_SIZE-4096-.patch"
Content-Disposition: attachment; 
	filename="0001-Don-t-run-f2fs-tests-on-systems-with-PAGE_SIZE-4096-.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jyps09wt0>
X-Attachment-Id: f_jyps09wt0

RnJvbSAxMjBmOGVkYWQwYjBjYjk1YWE0OTZiMmNjMWI4Yjk1NmY4YTZlNjJmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBBbmF0b2x5IFB1Z2FjaGV2IDxtYXRvcm9sYUBnbWFpbC5jb20+
CkRhdGU6IFR1ZSwgMzAgSnVsIDIwMTkgMTU6MDI6NDAgKzAzMDAKU3ViamVjdDogW1BBVENIXSBE
b24ndCBydW4gZjJmcyB0ZXN0cyBvbiBzeXN0ZW1zIHdpdGggUEFHRV9TSVpFID4gNEtCCgpEb24n
dCBydW4gZjJmcyB0ZXN0cyBvbiBzeXN0ZW1zIHdpdGggUEFHRV9TSVpFID4gNDA5NiBieXRlcywg
c2luY2UgZjJmcwppcyBub3Qgc3VwcG9ydGVkIG9uIHRoZXNlIHN5c3RlbXMgYW5kIG1vdW50aW5n
IGEgZjJmcyBmaWxlc3lzdGVtIGZhaWxzLgoKU2lnbmVkLW9mZi1ieTogQW5hdG9seSBQdWdhY2hl
diA8bWF0b3JvbGFAZ21haWwuY29tPgoKLS0tCiB0ZXN0cy9mMmZzX3Rlc3QuaW4gfCA2ICsrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL2Yy
ZnNfdGVzdC5pbiBiL3Rlc3RzL2YyZnNfdGVzdC5pbgppbmRleCAxZWE3N2M4MjYuLjdlMjhmY2Rj
YiAxMDA2NDQKLS0tIGEvdGVzdHMvZjJmc190ZXN0LmluCisrKyBiL3Rlc3RzL2YyZnNfdGVzdC5p
bgpAQCAtMTUsNSArMTUsMTEgQEAgaWYgISB3aGljaCBta2ZzLmYyZnMgPi9kZXYvbnVsbCAyPiYx
OyB0aGVuCiAgZXhpdCA3NwogZmkKIAorUEFHRV9TSVpFPSQoZ2V0Y29uZiBQQUdFX1NJWkUpCitG
MkZTX0JMS1NJWkU9NDA5NgoraWYgWyAkUEFHRV9TSVpFID4gJEYyRlNfQkxLU0laRSBdOyB0aGVu
CisgcHJpbnRmICJmMmZzIG5vdCBzdXBwb3J0ZWQgb24gUEFHRV9TSVpFKCVkKSAhPSAlZFxuIiAk
UEFHRV9TSVpFICRGMkZTX0JMS1NJWkUKKyBleGl0IDc3CitmaQogCiAiQGJ1aWxkZGlyQC9ncnVi
LWZzLXRlc3RlciIgZjJmcwotLSAKMi4yMi4wCgo=
--000000000000a4b345058ee4e54b--

