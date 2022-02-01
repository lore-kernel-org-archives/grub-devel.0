Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEqYv-0003LB-Io
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2022 05:39:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48914)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nEqYt-0003I0-8F
 for grub-devel@gnu.org; Tue, 01 Feb 2022 05:38:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:59543)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nEqYn-0006aZ-OH
 for grub-devel@gnu.org; Tue, 01 Feb 2022 05:38:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643711832;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=j5DHJ9LP880Y6COeyto+e3vbS3Pslb2/g7KdD6eZF1U=;
 b=LYyn5q/kF5vpPa+4iXJX/vM7p6cd5HdfXnrsnOmzavUUJJ6rZj8DGKrOakwNvvQAkD5w7o
 HciIXcmJFPpxm2N+PY7tBwlN4fy/RkQ/X0q5AHys53Mf5g5I7WwJY1scRRrTU1HSQeX1b0
 dTLhwsOTiWE05SD1GGaS9Px8aretzjg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-84-Cckr5f0rOCmCwoDaOy4OPA-1; Tue, 01 Feb 2022 05:36:04 -0500
X-MC-Unique: Cckr5f0rOCmCwoDaOy4OPA-1
Received: by mail-wm1-f72.google.com with SMTP id
 j18-20020a05600c1c1200b0034aeea95dacso1336636wms.8
 for <grub-devel@gnu.org>; Tue, 01 Feb 2022 02:36:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent
 :content-language:to:from:cc:subject;
 bh=j5DHJ9LP880Y6COeyto+e3vbS3Pslb2/g7KdD6eZF1U=;
 b=Id8/iHexp+/VBSObA/zipfjFdSahUe/G5/jtHZxyIZBJX5Xs9l1wrHly7O1os4JAD7
 scvFzLav8JXYho79qzWaXvvnGKhVWLK61vyc3szIwExCy5e4oFrbTHeoAHv2h6RVbO0I
 VTwc2mJof1To85FUfR4UW2jezzlhBoKUX5m09RQwUu8KzSVXz6qiCzx3X7llOUFKPKHc
 koef0A4sE8CZ+KxbQ+/dvOow9B4faCHcVyCbEOIzYvf1FF1G/J2oFcC5FnKQ43O0AIuf
 uhrwZSt3Ucbt8HflqEq2SHmXyPb/aZ+L96vtrmlqPiDicJnsxFLGjktcPX30aLw3UqjQ
 RsCw==
X-Gm-Message-State: AOAM532FDpUy7B+8197/pCq9Zare19jkZ0SiL8zJ3dpMLtmT5cAEMHHB
 aAgm1Cksrej5SY3roNsdeOLWketmSOqB7tNsxoKG462eBaqtUb4nW7VZflML4MQ02xTBda1wsVE
 Dn2KPstL3hM7AGfR5fumGBCIWNpbUHVY8WKrdyun0tbhlyuUI4pepnH81/PetnSA=
X-Received: by 2002:a5d:430f:: with SMTP id h15mr135313wrq.15.1643711763255;
 Tue, 01 Feb 2022 02:36:03 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxyjepAK/2ROIw0JNO4MqboPIYtPoF0rG7t6S7+Z8P4jJ2oVhJ16Kq9QIEqDvB/VW8tPPFk+w==
X-Received: by 2002:a5d:430f:: with SMTP id h15mr135295wrq.15.1643711762965;
 Tue, 01 Feb 2022 02:36:02 -0800 (PST)
Received: from [192.168.1.40] (82-64-217-13.subs.proxad.net. [82.64.217.13])
 by smtp.gmail.com with ESMTPSA id m25sm1587834wml.47.2022.02.01.02.36.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Feb 2022 02:36:02 -0800 (PST)
Message-ID: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
Date: Tue, 1 Feb 2022 11:36:01 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Content-Language: fr-FR
To: grub-devel@gnu.org
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH] search: new --efidisk-only option on EFI systems
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------rTFZjwQJDJv1cAozd5Aah8xf"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.081,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 01 Feb 2022 10:38:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------rTFZjwQJDJv1cAozd5Aah8xf
Content-Type: multipart/mixed; boundary="------------0HAtF7HD0TArhwAS2zO8cW20";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
Subject: [PATCH] search: new --efidisk-only option on EFI systems

--------------0HAtF7HD0TArhwAS2zO8cW20
Content-Type: multipart/mixed; boundary="------------ZasbaubKGkO4k1OfNgduiQyf"

--------------ZasbaubKGkO4k1OfNgduiQyf
Content-Type: multipart/alternative;
 boundary="------------C9udJYtn6XDZwxsiDWdgazL0"

--------------C9udJYtn6XDZwxsiDWdgazL0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

V2hlbiB1c2luZyAnc2VhcmNoJyBvbiBFRkkgc3lzdGVtcywgd2Ugc29tZXRpbWVzIHdhbnQg
dG8gZXhjbHVkZSBkZXZpY2VzIA0KdGhhdCBhcmUgbm90IEVGSSBkaXNrcyAoZS5nLiBtZCwg
bHZtKS4NClRoaXMgaXMgdHlwaWNhbGx5IHVzZWQgd2hlbiB3YW50aW5nIHRvIGNoYWlubG9h
ZCB3aGVuIGhhdmluZyBhIHNvZnR3YXJlIA0KcmFpZCAobWQpIGZvciBFRkkgcGFydGl0aW9u
Og0KDQp3aXRoIG5vIG9wdGlvbiwgJ3NlYXJjaCAtLWZpbGUgL0VGSS9yZWRoYXQvc2hpbXg2
NC5lZmknIHNldHMgcm9vdCBlbnZ2YXIgDQp0byAnbWQvYm9vdF9lZmknIHdoaWNoIGNhbm5v
dCBiZSB1c2VkIGZvciBjaGFpbmxvYWRpbmcgc2luY2UgdGhlcmUgaXMgbm8gDQplZmZlY3Rp
dmUgRUZJIGRldmljZSBiZWhpbmQuDQoNCkV4YW1wbGUgb2YgImdydWIuY2ZnIiBmaWxlIHVz
ZWQgdG8gY2hhaW5sb2FkIHdoZW4gc3lzdGVtIGJvb3RzIG92ZXIgdGhlIA0KbmV0d29yazoN
Cg0Kfn5+DQoNCm1lbnVlbnRyeSAnQ2hhaW5sb2FkIEdydWIyIEVGSSBmcm9tIEVTUCcgLS1p
ZCBsb2NhbCB7DQoNCiDCoCB1bnNldCByb290DQoNCiDCoCBzZWFyY2ggLS1maWxlIC0tbm8t
ZmxvcHB5IC0tZWZpZGlzay1vbmx5IC0tc2V0PXJvb3QgL0VGSS9CT09UL0JPT1RYNjQuRUZJ
DQoNCiDCoCBpZiBbIC1mICgkcm9vdCkvRUZJL0JPT1QvZ3J1Yng2NC5lZmkgXTsgdGhlbg0K
DQogwqDCoMKgIGNoYWlubG9hZGVyICgkcm9vdCkvRUZJL0JPT1QvZ3J1Yng2NC5lZmkNCg0K
IMKgIGVsaWYgWyAtZiAoJHJvb3QpL0VGSS9yZWRoYXQvc2hpbXg2NC5lZmkgXTsgdGhlbg0K
DQogwqDCoMKgIGNoYWlubG9hZGVyICgkcm9vdCkvRUZJL3JlZGhhdC9zaGlteDY0LmVmaQ0K
DQogwqAgZWxpZiBbIC1mICgkcm9vdCkvRUZJL3JlZGhhdC9ncnVieDY0LmVmaSBdOyB0aGVu
DQoNCiDCoMKgwqAgY2hhaW5sb2FkZXIgKCRyb290KS9FRkkvcmVkaGF0L2dydWJ4NjQuZWZp
DQoNCiDCoCBmaQ0KDQp9DQoNCn5+fg0KDQoNClRoaXMgcGF0Y2ggaGFzIGJlZW4gdGVzdGVk
IG9uIFFFTVUvS1ZNIHN5c3RlbXMgYW5kIFZNV2FyZSBWTXMgKGF0IA0KaGFyZHdhcmUgbGV2
ZWwgNi43IGFuZCA3LjB1MikuDQoNClJlbGF0ZWQgUmVkIEhhdCBCWiAocHVibGljKTogDQpo
dHRwczovL2J1Z3ppbGxhLnJlZGhhdC5jb20vc2hvd19idWcuY2dpP2lkPTIwNDg5MDQNCg0K

--------------C9udJYtn6XDZwxsiDWdgazL0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>

    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body>
    <p>When using 'search' on EFI systems, we sometimes want to exclude
      devices that are not EFI disks (e.g. md, lvm).<br>
      This is typically used when wanting to chainload when having a
      software raid (md) for EFI partition:</p>
    <p>with no option, 'search --file /EFI/redhat/shimx64.efi' sets root
      envvar to 'md/boot_efi' which cannot be used for chainloading
      since there is no effective EFI device behind.</p>
    <p>Example of "grub.cfg" file used to chainload when system boots
      over the network:</p>
    <p>~~~</p>
    <pre>menuentry 'Chainload Grub2 EFI from ESP' --id local {</pre>
    <pre>=C2=A0 unset root</pre>
    <pre>=C2=A0 search --file --no-floppy --efidisk-only --set=3Droot /EF=
I/BOOT/BOOTX64.EFI</pre>
    <pre>=C2=A0 if [ -f ($root)/EFI/BOOT/grubx64.efi ]; then</pre>
    <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/BOOT/grubx64.efi</pre=
>
    <pre>=C2=A0 elif [ -f ($root)/EFI/redhat/shimx64.efi ]; then</pre>
    <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/shimx64.efi</p=
re>
    <pre>=C2=A0 elif [ -f ($root)/EFI/redhat/grubx64.efi ]; then</pre>
    <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/grubx64.efi</p=
re>
    <pre>=C2=A0 fi</pre>
    <pre>}</pre>
    <p>~~~</p>
    <p><br>
    </p>
    <p>This patch has been tested on QEMU/KVM systems and VMWare VMs (at
      hardware level 6.7 and 7.0u2).</p>
    <p>Related Red Hat BZ (public):
      <a class=3D"moz-txt-link-freetext" href=3D"https://bugzilla.redhat.=
com/show_bug.cgi?id=3D2048904">https://bugzilla.redhat.com/show_bug.cgi?i=
d=3D2048904</a><br>
    </p>
  </body>
</html>
--------------C9udJYtn6XDZwxsiDWdgazL0--

--------------ZasbaubKGkO4k1OfNgduiQyf
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-search-new-efidisk-only-option-on-EFI-systems.patch"
Content-Disposition: attachment;
 filename="0001-search-new-efidisk-only-option-on-EFI-systems.patch"
Content-Transfer-Encoding: base64

RnJvbSA0NmE4NjkzOTUzMzMzZTA4ZmQyZGY0ZjcyMjQ4M2I4ZGIwZjdkYTYyIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/UmVuYXVkPTIwTT1DMz1BOXRyaWNo
Pz0gPHJtZXRyaWNoQHJlZGhhdC5jb20+CkRhdGU6IFR1ZSwgMSBGZWIgMjAyMiAwNzoxNzoy
NCArMDEwMApTdWJqZWN0OiBbUEFUQ0hdIHNlYXJjaDogbmV3IC0tZWZpZGlzay1vbmx5IG9w
dGlvbiBvbiBFRkkgc3lzdGVtcwpNSU1FLVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRl
eHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJp
dAoKV2hlbiB1c2luZyAnc2VhcmNoJyBvbiBFRkkgc3lzdGVtcywgd2Ugc29tZXRpbWVzIHdh
bnQgdG8gZXhjbHVkZSBkZXZpY2VzCnRoYXQgYXJlIG5vdCBFRkkgZGlza3MgKGUuZy4gbWQs
IGx2bSkuClRoaXMgaXMgdHlwaWNhbGx5IHVzZWQgd2hlbiB3YW50aW5nIHRvIGNoYWlubG9h
ZCB3aGVuIGhhdmluZyBhIHNvZnR3YXJlCnJhaWQgKG1kKSBmb3IgRUZJIHBhcnRpdGlvbjoK
d2l0aCBubyBvcHRpb24sICdzZWFyY2ggLS1maWxlIC9FRkkvcmVkaGF0L3NoaW14NjQuZWZp
JyBzZXRzIHJvb3QgZW52dmFyCnRvICdtZC9ib290X2VmaScgd2hpY2ggY2Fubm90IGJlIHVz
ZWQgZm9yIGNoYWlubG9hZGluZyBzaW5jZSB0aGVyZSBpcyBubwplZmZlY3RpdmUgRUZJIGRl
dmljZSBiZWhpbmQuCgpTaWduZWQtb2ZmLWJ5OiBSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNo
QHJlZGhhdC5jb20+CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaC5j
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaC5jCmluZGV4IGVkMDkwYjNhZi4uNWUxZTg4
NjQzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoLmMKKysrIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaC5jCkBAIC00OCw2ICs0OCw5IEBAIHN0cnVjdCBzZWFy
Y2hfY3R4CiAgIGNvbnN0IGNoYXIgKmtleTsKICAgY29uc3QgY2hhciAqdmFyOwogICBpbnQg
bm9fZmxvcHB5OworI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKyAgaW50IGVmaWRpc2tfb25s
eTsKKyNlbmRpZgogICBjaGFyICoqaGludHM7CiAgIHVuc2lnbmVkIG5oaW50czsKICAgaW50
IGNvdW50OwpAQCAtNjQsNyArNjcsMjggQEAgaXRlcmF0ZV9kZXZpY2UgKGNvbnN0IGNoYXIg
Km5hbWUsIHZvaWQgKmRhdGEpCiAgIC8qIFNraXAgZmxvcHB5IGRyaXZlcyB3aGVuIHJlcXVl
c3RlZC4gICovCiAgIGlmIChjdHgtPm5vX2Zsb3BweSAmJgogICAgICAgbmFtZVswXSA9PSAn
ZicgJiYgbmFtZVsxXSA9PSAnZCcgJiYgbmFtZVsyXSA+PSAnMCcgJiYgbmFtZVsyXSA8PSAn
OScpCi0gICAgcmV0dXJuIDE7CisgICAgcmV0dXJuIDA7CisKKyNpZmRlZiBHUlVCX01BQ0hJ
TkVfRUZJCisgIC8qIExpbWl0IHRvIEVGSSBkaXNrcyB3aGVuIHJlcXVlc3RlZC4gICovCisg
IGlmIChjdHgtPmVmaWRpc2tfb25seSkKKyAgICB7CisgICAgICBncnViX2RldmljZV90IGRl
djsKKyAgICAgIGRldiA9IGdydWJfZGV2aWNlX29wZW4gKG5hbWUpOworICAgICAgaWYgKCEg
ZGV2KQorCXsKKwkgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworCSAgcmV0dXJuIDA7
CisJfQorICAgICAgaWYgKCEgZGV2LT5kaXNrIHx8IGRldi0+ZGlzay0+ZGV2LT5pZCAhPSBH
UlVCX0RJU0tfREVWSUNFX0VGSURJU0tfSUQpCisJeworCSAgZ3J1Yl9kZXZpY2VfY2xvc2Ug
KGRldik7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwkgIHJldHVybiAwOwor
CX0KKyAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYpOworICAgIH0KKyNlbmRpZgogCiAj
aWZkZWYgRE9fU0VBUkNIX0ZTX1VVSUQKICNkZWZpbmUgY29tcGFyZV9mbiBncnViX3N0cmNh
c2VjbXAKQEAgLTI2MiwxMiArMjg2LDE4IEBAIHRyeSAoc3RydWN0IHNlYXJjaF9jdHggKmN0
eCkKIAogdm9pZAogRlVOQ19OQU1FIChjb25zdCBjaGFyICprZXksIGNvbnN0IGNoYXIgKnZh
ciwgaW50IG5vX2Zsb3BweSwKKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCisJICAgaW50IGVm
aWRpc2tfb25seSwKKyNlbmRpZgogCSAgIGNoYXIgKipoaW50cywgdW5zaWduZWQgbmhpbnRz
KQogewogICBzdHJ1Y3Qgc2VhcmNoX2N0eCBjdHggPSB7CiAgICAgLmtleSA9IGtleSwKICAg
ICAudmFyID0gdmFyLAogICAgIC5ub19mbG9wcHkgPSBub19mbG9wcHksCisjaWZkZWYgR1JV
Ql9NQUNISU5FX0VGSQorICAgIC5lZmlkaXNrX29ubHkgPSBlZmlkaXNrX29ubHksCisjZW5k
aWYKICAgICAuaGludHMgPSBoaW50cywKICAgICAubmhpbnRzID0gbmhpbnRzLAogICAgIC5j
b3VudCA9IDAsCkBAIC0zMDMsOCArMzMzLDEyIEBAIGdydWJfY21kX2RvX3NlYXJjaCAoZ3J1
Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgaW50IGFyZ2MsCiAg
IGlmIChhcmdjID09IDApCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9B
UkdVTUVOVCwgTl8oIm9uZSBhcmd1bWVudCBleHBlY3RlZCIpKTsKIAotICBGVU5DX05BTUUg
KGFyZ3NbMF0sIGFyZ2MgPT0gMSA/IDAgOiBhcmdzWzFdLCAwLCAoYXJncyArIDIpLAotCSAg
ICAgYXJnYyA+IDIgPyBhcmdjIC0gMiA6IDApOworICBGVU5DX05BTUUgKGFyZ3NbMF0sIGFy
Z2MgPT0gMSA/IDAgOiBhcmdzWzFdLCAwLAorI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKwkg
ICAgIC8qIGVmaWRpc2tfb25seSAqLworCSAgICAgMCwKKyNlbmRpZgorCSAgICAgKGFyZ3Mg
KyAyKSwgYXJnYyA+IDIgPyBhcmdjIC0gMiA6IDApOwogCiAgIHJldHVybiBncnViX2Vycm5v
OwogfQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMgYi9n
cnViLWNvcmUvY29tbWFuZHMvc2VhcmNoX3dyYXAuYwppbmRleCA0N2ZjOGViOTkuLmFlZDc1
YjIzNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMKKysr
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMKQEAgLTQwLDYgKzQwLDkgQEAg
c3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0KICAgICAg
Tl8oIlNldCBhIHZhcmlhYmxlIHRvIHRoZSBmaXJzdCBkZXZpY2UgZm91bmQuIiksIE5fKCJW
QVJOQU1FIiksCiAgICAgIEFSR19UWVBFX1NUUklOR30sCiAgICAgeyJuby1mbG9wcHkiLAkn
bicsIDAsIE5fKCJEbyBub3QgcHJvYmUgYW55IGZsb3BweSBkcml2ZS4iKSwgMCwgMH0sCisj
aWZkZWYgR1JVQl9NQUNISU5FX0VGSQorICAgIHsiZWZpZGlzay1vbmx5IiwJMCwgMCwgTl8o
Ik9ubHkgcHJvYmUgRUZJIGRpc2tzLiIpLCAwLCAwfSwKKyNlbmRpZgogICAgIHsiaGludCIs
CSAgICAgICAgJ2gnLCBHUlVCX0FSR19PUFRJT05fUkVQRUFUQUJMRSwKICAgICAgTl8oIkZp
cnN0IHRyeSB0aGUgZGV2aWNlIEhJTlQuIElmIEhJTlQgZW5kcyBpbiBjb21tYSwgIgogCSJh
bHNvIHRyeSBzdWJwYXJ0aXRpb25zIiksIE5fKCJISU5UIiksIEFSR19UWVBFX1NUUklOR30s
CkBAIC03Myw2ICs3Niw5IEBAIGVudW0gb3B0aW9ucwogICAgIFNFQVJDSF9GU19VVUlELAog
ICAgIFNFQVJDSF9TRVQsCiAgICAgU0VBUkNIX05PX0ZMT1BQWSwKKyNpZmRlZiBHUlVCX01B
Q0hJTkVfRUZJCisgICAgU0VBUkNIX0VGSURJU0tfT05MWSwKKyNlbmRpZgogICAgIFNFQVJD
SF9ISU5ULAogICAgIFNFQVJDSF9ISU5UX0lFRUUxMjc1LAogICAgIFNFQVJDSF9ISU5UX0JJ
T1MsCkBAIC0xODIsMTIgKzE4OCwyMSBAQCBncnViX2NtZF9zZWFyY2ggKGdydWJfZXh0Y21k
X2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCiAKICAgaWYgKHN0YXRl
W1NFQVJDSF9MQUJFTF0uc2V0KQogICAgIGdydWJfc2VhcmNoX2xhYmVsIChpZCwgdmFyLCBz
dGF0ZVtTRUFSQ0hfTk9fRkxPUFBZXS5zZXQsIAorI2lmZGVmIEdSVUJfTUFDSElORV9FRkkK
KwkJICAgICAgIHN0YXRlW1NFQVJDSF9FRklESVNLX09OTFldLnNldCwKKyNlbmRpZgogCQkg
ICAgICAgaGludHMsIG5oaW50cyk7CiAgIGVsc2UgaWYgKHN0YXRlW1NFQVJDSF9GU19VVUlE
XS5zZXQpCiAgICAgZ3J1Yl9zZWFyY2hfZnNfdXVpZCAoaWQsIHZhciwgc3RhdGVbU0VBUkNI
X05PX0ZMT1BQWV0uc2V0LAorI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKwkJCSBzdGF0ZVtT
RUFSQ0hfRUZJRElTS19PTkxZXS5zZXQsCisjZW5kaWYKIAkJCSBoaW50cywgbmhpbnRzKTsK
ICAgZWxzZSBpZiAoc3RhdGVbU0VBUkNIX0ZJTEVdLnNldCkKICAgICBncnViX3NlYXJjaF9m
c19maWxlIChpZCwgdmFyLCBzdGF0ZVtTRUFSQ0hfTk9fRkxPUFBZXS5zZXQsIAorI2lmZGVm
IEdSVUJfTUFDSElORV9FRkkKKwkJCSBzdGF0ZVtTRUFSQ0hfRUZJRElTS19PTkxZXS5zZXQs
CisjZW5kaWYKIAkJCSBoaW50cywgbmhpbnRzKTsKICAgZWxzZQogICAgIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0lOVkFMSURfQ09NTUFORCwgInVuc3BlY2lmaWVkIHNlYXJjaCB0eXBlIik7
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc2VhcmNoLmggYi9pbmNsdWRlL2dydWIvc2Vh
cmNoLmgKaW5kZXggZDgwMzQ3ZGYzLi5mYzA1OGFkZDIgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9zZWFyY2guaAorKysgYi9pbmNsdWRlL2dydWIvc2VhcmNoLmgKQEAgLTIwLDEwICsy
MCwxOSBAQAogI2RlZmluZSBHUlVCX1NFQVJDSF9IRUFERVIgMQogCiB2b2lkIGdydWJfc2Vh
cmNoX2ZzX2ZpbGUgKGNvbnN0IGNoYXIgKmtleSwgY29uc3QgY2hhciAqdmFyLCBpbnQgbm9f
ZmxvcHB5LAorI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKwkJCSAgaW50IGVmaWRpc2tfb25s
eSwKKyNlbmRpZgogCQkJICBjaGFyICoqaGludHMsIHVuc2lnbmVkIG5oaW50cyk7CiB2b2lk
IGdydWJfc2VhcmNoX2ZzX3V1aWQgKGNvbnN0IGNoYXIgKmtleSwgY29uc3QgY2hhciAqdmFy
LCBpbnQgbm9fZmxvcHB5LAorI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKwkJCSAgaW50IGVm
aWRpc2tfb25seSwKKyNlbmRpZgogCQkJICBjaGFyICoqaGludHMsIHVuc2lnbmVkIG5oaW50
cyk7CiB2b2lkIGdydWJfc2VhcmNoX2xhYmVsIChjb25zdCBjaGFyICprZXksIGNvbnN0IGNo
YXIgKnZhciwgaW50IG5vX2Zsb3BweSwKKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCisJCQlp
bnQgZWZpZGlza19vbmx5LAorI2VuZGlmCiAJCQljaGFyICoqaGludHMsIHVuc2lnbmVkIG5o
aW50cyk7CiAKICNlbmRpZgotLSAKMi4zNC4xCgo=
--------------ZasbaubKGkO4k1OfNgduiQyf--


--------------0HAtF7HD0TArhwAS2zO8cW20--

--------------rTFZjwQJDJv1cAozd5Aah8xf
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmH5DREFAwAAAAAACgkQXRKQlPtuQyYZ
DhAAlLkSURf6OuG9AodD077rgGglwiEaIdOIhSKL413DoV1kfUX7JZd5ga2Eh/5lA2GqQ7zq0Qfe
KRkGdCMzDYW2HjbLGmhpjllDuNdTLRotw43URdCjNEc37SC04kPlzZ98p+Wv+Fat315VKV1bqJ1c
peCwJyWkFsTB5WiHEtmHKLOQ2MlsDDUzoPD9jCtecoPTxLJBcRcD30HkFeQy8lHDZdDgK/6zMXpo
tt0x2cSB5l9aIUHXOw+q5FKxs94mYOLswY6ay/Hg+dX0sdNdAowF+I1m2UARzcP2QpKeQiDwypHX
hIVzzACNAd4f3wyIH0U28uVC9REn7MSS/glSBV9619ulwje7AmilpBlckFv1AjIEPpwSoPZ8eBml
PAVFEY5uZsiynBbx4zkq8fZjdsL51YfeTt9nbO3ImFWf2agYLXnqtnnCfA64e/QIbNpDeKfjJ0zZ
G90/mGvnmd57/FxUMASuzpE7+d++W9mb0Xl8D/Rp4/cwonmvosZWcRG1KJrb4Lp8+U8ycmkNf8ne
vLPQJuPdEdLyAm3f99sC0Aw8K2QU2l9KARZdlkwcPBTN6JrdU9+5xnb2l2Vayam72LjwYxZTXyky
cIUKgh9pro1rq8g15Y+T/uj0boaqQvAbFdCTC3T4kseCNz312IWOpVLS3AfmdDhw3gt+EyTm4ifA
Kd0=
=S6Tm
-----END PGP SIGNATURE-----

--------------rTFZjwQJDJv1cAozd5Aah8xf--


