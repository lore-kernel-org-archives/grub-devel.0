Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEqYw-0003Me-Re
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2022 05:39:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48896)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nEqYt-0003H5-8D
 for grub-devel@gnu.org; Tue, 01 Feb 2022 05:38:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:38055)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nEqYo-0006hO-9D
 for grub-devel@gnu.org; Tue, 01 Feb 2022 05:38:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643711928;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=veXofMpMbVFRteFm4xIr0yTcEbzUdvD4/Yd8DMjZWRA=;
 b=EmOs8q88lVLfBbBgoJ+nxtsKCl1XHM9ty2RiClIj++C+ILbVF4pgsm1R1Y+jiCwcBxUjDO
 E7MRqupDyVtHWCtAiPdysA/qiJtudMKIo1u/ExcN3uZ2JAlw7OunmoU3h/E/bQfiK7lg3A
 jvBFdn78Z7IYThPSXcDneWX8OzpzaeE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-632-6QacZqbuODK-9RPg3LnejQ-1; Tue, 01 Feb 2022 05:38:45 -0500
X-MC-Unique: 6QacZqbuODK-9RPg3LnejQ-1
Received: by mail-wm1-f71.google.com with SMTP id
 bg23-20020a05600c3c9700b0034bb19dfdc0so3570014wmb.1
 for <grub-devel@gnu.org>; Tue, 01 Feb 2022 02:38:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent
 :content-language:to:cc:from:subject;
 bh=veXofMpMbVFRteFm4xIr0yTcEbzUdvD4/Yd8DMjZWRA=;
 b=S8GTgnJN1holr2dTtu3eh/HEFQl8SK4A10QOge3yiUOqunR8nv6zcm7WyzAV5yM0LQ
 OyoPbRhL/le8R0LsCbRZ0EwNs4xKE6mkXLZI+4ytIvMx49ZzHl8iItloOqrXRh8dGTlO
 EOp4wdgPiN24o0q/Q4pHuyjv8OMWKVMEgtV+kVSgdhEAeaGCW3B3d6F67UYxUOWj7LoP
 3vYel+pCaT4MOulWNliHJFjSMmhumaDBg7HYe9pSXvyw585N3w+7jNoII4TAp2bKcwW4
 kdcWn1WoBcAoZ389LEmAxvypYYqdUMPO8UB54dH3pbsPW8vw8fsWRXd7Ei1zgzG3FqHK
 wmdA==
X-Gm-Message-State: AOAM532JEN83H1GISfStxEh9DmGFguOiDz79ceikqJJTpa1ItRua/9pf
 abzU8kvyZkKLP/4cCQiigjpQzFd0Js9s1nK+LZfBxdwA7y+Xe2S2yQFEyM07OpIgiKMRpKxq9px
 YbyXnk6et/Xw+Cql7mlICES/LlyIeSWO7FIQ8GV+FEyDmRtguhET57Xl08yI3I5M=
X-Received: by 2002:a05:600c:1c1c:: with SMTP id
 j28mr1209408wms.138.1643711923809; 
 Tue, 01 Feb 2022 02:38:43 -0800 (PST)
X-Google-Smtp-Source: ABdhPJw5QOw03yZOOvoUKlulK+gYZIbpPbdwfAIAtMBbBihkI/JG1IYTCwBz9C1AT4cY2LPGOmrUSA==
X-Received: by 2002:a05:600c:1c1c:: with SMTP id
 j28mr1209388wms.138.1643711923523; 
 Tue, 01 Feb 2022 02:38:43 -0800 (PST)
Received: from [192.168.1.40] (82-64-217-13.subs.proxad.net. [82.64.217.13])
 by smtp.gmail.com with ESMTPSA id r17sm1858455wmq.33.2022.02.01.02.38.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Feb 2022 02:38:42 -0800 (PST)
Message-ID: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>
Date: Tue, 1 Feb 2022 11:38:42 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Content-Language: fr-FR
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
Subject: [PATCH] efi: make sure EFI disk controllers are connected when,
 discovering devices
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ssz38MhIy0eDn84h3JDKsYgm"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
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
--------------ssz38MhIy0eDn84h3JDKsYgm
Content-Type: multipart/mixed; boundary="------------jgbBlSOxHACtaf2rS3FW5DGN";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>
Subject: [PATCH] efi: make sure EFI disk controllers are connected when,
 discovering devices

--------------jgbBlSOxHACtaf2rS3FW5DGN
Content-Type: multipart/mixed; boundary="------------acP7o4xL0TCJaV7kcykSn3v3"

--------------acP7o4xL0TCJaV7kcykSn3v3
Content-Type: multipart/alternative;
 boundary="------------Q8MOWKzb0n0x9uSSy46poeM4"

--------------Q8MOWKzb0n0x9uSSy46poeM4
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

V2hlbiBlZmkucXVpY2tib290IGlzIGVuYWJsZWQgb24gVk1XYXJlICh3aGljaCBpcyB0aGUg
ZGVmYXVsdCBmb3IgDQpoYXJkd2FyZSByZWxlYXNlIDE2IGFuZCBsYXRlciksIGl0IG1heSBo
YXBwZW4gdGhhdCBub3QgYWxsIEVGSSBkZXZpY2VzIA0KYXJlIGNvbm5lY3RlZC4NCg0KRHVl
IHRvIHRoaXMsIGJyb3dzaW5nIHRoZSBkZXZpY2VzIGluIG1ha2VfZGV2aWNlcygpIGp1c3Qg
ZmFpbHMgdG8gZmluZCANCmRldmljZXMsIGluIHBhcnRpY3VsYXIgcGFydGl0aW9ucyBmb3Ig
YSBnaXZlbiBkaXNrLg0KVGhpcyB0eXBpY2FsbHkgaGFwcGVucyB3aGVuIG5ldHdvcmsgYm9v
dGluZywgdGhlbiB0cnlpbmcgdG8gY2hhaW5sb2FkIHRvIA0KbG9jYWwgZGlzayAodGhpcyBp
cyB1c2VkIGluIGRlcGxveW1lbnQgdG9vbHMgc3VjaCBhcyBSZWQgSGF0IFNhdGVsbGl0ZSku
DQoNClRoaXMgcGF0Y2ggbWFrZXMgc3VyZSBhbGwgY29udHJvbGxlcnMgYXJlIGNvbm5lY3Rl
ZCBiZWZvcmUgZW51bWVyYXRpbmcgDQp0aGUgZGlza3MuDQoNCkl0IGJsaW5kbHkgY2FsbHMg
dGhlIEVGSSBDb25uZWN0Q29udHJvbGxlciBmdW5jdGlvbiB3aXRoIHJlY3Vyc2l2ZSANCm9w
dGlvbiBhbmQganVzdCBpZ25vcmVzIHRoZSByZXN1bHQsIHdoaWNoIGlzIDAgKEVGSV9TVUND
RVNTKSBvciAxNCANCihFRklfTk9UX0ZPVU5EKSB3aGVuIHRoZSBoYW5kbGUgaXMgbm90IGEg
Y29udHJvbGxlci4NCg0KRXhhbXBsZSBvZiAiZ3J1Yi5jZmciIGZpbGUgdXNlZCB0byBjaGFp
bmxvYWQgd2hlbiBzeXN0ZW0gYm9vdHMgb3ZlciB0aGUgDQpuZXR3b3JrOg0KDQp+fn4NCg0K
bWVudWVudHJ5ICdDaGFpbmxvYWQgR3J1YjIgRUZJIGZyb20gRVNQJyAtLWlkIGxvY2FsIHsN
Cg0KIMKgIHVuc2V0IHJvb3QNCg0KIMKgIHNlYXJjaCAtLWZpbGUgLS1uby1mbG9wcHkgLS1l
ZmlkaXNrLW9ubHkgLS1zZXQ9cm9vdCAvRUZJL0JPT1QvQk9PVFg2NC5FRkkNCg0KIMKgIGlm
IFsgLWYgKCRyb290KS9FRkkvQk9PVC9ncnVieDY0LmVmaSBdOyB0aGVuDQoNCiDCoMKgwqAg
Y2hhaW5sb2FkZXIgKCRyb290KS9FRkkvQk9PVC9ncnVieDY0LmVmaQ0KDQogwqAgZWxpZiBb
IC1mICgkcm9vdCkvRUZJL3JlZGhhdC9zaGlteDY0LmVmaSBdOyB0aGVuDQoNCiDCoMKgwqAg
Y2hhaW5sb2FkZXIgKCRyb290KS9FRkkvcmVkaGF0L3NoaW14NjQuZWZpDQoNCiDCoCBlbGlm
IFsgLWYgKCRyb290KS9FRkkvcmVkaGF0L2dydWJ4NjQuZWZpIF07IHRoZW4NCg0KIMKgwqDC
oCBjaGFpbmxvYWRlciAoJHJvb3QpL0VGSS9yZWRoYXQvZ3J1Yng2NC5lZmkNCg0KIMKgIGZp
DQoNCn0NCg0Kfn5+DQoNClRoaXMgcGF0Y2ggaGFzIGJlZW4gdGVzdGVkIG9uIFFFTVUvS1ZN
IHN5c3RlbXMgKGZvciBub24gcmVncmVzc2lvbikgYW5kIA0KVk1XYXJlIFZNcyAoYXQgaGFy
ZHdhcmUgbGV2ZWwgNi43IGFuZCA3LjB1Miwgd2l0aCBhbmQgd2l0aG91dCBxdWlja2Jvb3Qg
DQpmb3IgZnVuY3Rpb25hbGl0eSB0ZXN0aW5nKS4NCg0KDQo=
--------------Q8MOWKzb0n0x9uSSy46poeM4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>

    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body>
    <p>When efi.quickboot is enabled on VMWare (which is the default for
      hardware release 16 and later), it may happen that not all EFI
      devices are connected.</p>
    <p>Due to this, browsing the devices in make_devices() just fails to
      find devices, in particular partitions for a given disk.<br>
      This typically happens when network booting, then trying to
      chainload to local disk (this is used in deployment tools such as
      Red Hat Satellite).<br>
      <br>
      This patch makes sure all controllers are connected before
      enumerating the disks.</p>
    <p>It blindly calls the EFI ConnectController function with
      recursive option and just ignores the result, which is 0
      (EFI_SUCCESS) or 14 (EFI_NOT_FOUND) when the handle is not a
      controller.<br>
    </p>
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
    <p>This patch has been tested on QEMU/KVM systems (for non
      regression) and VMWare VMs (at hardware level 6.7 and 7.0u2, with
      and without quickboot for functionality testing).</p>
    <p><br>
    </p>
  </body>
</html>
--------------Q8MOWKzb0n0x9uSSy46poeM4--

--------------acP7o4xL0TCJaV7kcykSn3v3
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-efi-make-sure-EFI-disk-controllers-are-connected-whe.patch"
Content-Disposition: attachment;
 filename*0="0001-efi-make-sure-EFI-disk-controllers-are-connected-whe.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBlYWRmZjIxY2U3ODE0MzBlZDY5OWU3Mjc5ODcxYTcxNTM0MjU3NTAyIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBGZWRvcmEgTmluamFzIDxncnViMi1vd25lckBmZWRv
cmFwcm9qZWN0Lm9yZz4KRGF0ZTogTW9uLCAzMSBKYW4gMjAyMiAxNToyMTo0MSArMDEwMApT
dWJqZWN0OiBbUEFUQ0hdIGVmaTogbWFrZSBzdXJlIEVGSSBkaXNrIGNvbnRyb2xsZXJzIGFy
ZSBjb25uZWN0ZWQgd2hlbgogZGlzY292ZXJpbmcgZGV2aWNlcwpNSU1FLVZlcnNpb246IDEu
MApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFu
c2Zlci1FbmNvZGluZzogOGJpdAoKV2hlbiBlZmkucXVpY2tib290IGlzIGVuYWJsZWQgb24g
Vk1XYXJlICh3aGljaCBpcyB0aGUgZGVmYXVsdCBmb3IKaGFyZHdhcmUgcmVsZWFzZSAxNiBh
bmQgbGF0ZXIpLCBpdCBtYXkgaGFwcGVuIHRoYXQgbm90IGFsbCBFRkkgZGV2aWNlcwphcmUg
Y29ubmVjdGVkLiBEdWUgdG8gdGhpcywgYnJvd3NpbmcgdGhlIGRldmljZXMgaW4gbWFrZV9k
ZXZpY2VzKCkganVzdApmYWlscyB0byBmaW5kIGRldmljZXMsIGluIHBhcnRpY3VsYXIgcGFy
dGl0aW9ucyBmb3IgYSBnaXZlbiBkaXNrLgpUaGlzIHR5cGljYWxseSBoYXBwZW5zIHdoZW4g
bmV0d29yayBib290aW5nLCB0aGVuIHRyeWluZyB0byBjaGFpbmxvYWQgdG8KbG9jYWwgZGlz
ayAodGhpcyBpcyB1c2VkIGluIGRlcGxveW1lbnQgdG9vbHMgc3VjaCBhcyBSZWQgSGF0IFNh
dGVsbGl0ZSkuCgpUaGlzIHBhdGNoIG1ha2VzIHN1cmUgYWxsIGNvbnRyb2xsZXJzIGFyZSBj
b25uZWN0ZWQgYmVmb3JlIGVudW1lcmF0aW5nCnRoZSBkaXNrcy4gSXQgYmxpbmRseSBjYWxs
cyB0aGUgRUZJIENvbm5lY3RDb250cm9sbGVyIGZ1bmN0aW9uIHdpdGgKcmVjdXJzaXZlIG9w
dGlvbiBhbmQganVzdCBpZ25vcmVzIHRoZSByZXN1bHQsIHdoaWNoIGlzIDAgKEVGSV9TVUND
RVNTKQpvciAxNCAoRUZJX05PVF9GT1VORCkgd2hlbiB0aGUgaGFuZGxlIGlzIG5vdCBhIGNv
bnRyb2xsZXIuCgpTaWduZWQtb2ZmLWJ5OiBSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJl
ZGhhdC5jb20+CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYyBi
L2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKaW5kZXggZjA3N2I1ZjU1Li4wYjE2YzM4
NjggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKKysrIGIvZ3J1
Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYwpAQCAtMzg3LDYgKzM4NywxNiBAQCBzdGF0aWMg
dm9pZAogZW51bWVyYXRlX2Rpc2tzICh2b2lkKQogewogICBzdHJ1Y3QgZ3J1Yl9lZmlkaXNr
X2RhdGEgKmRldmljZXM7CisgIHVuc2lnbmVkIGk7CisgIGdydWJfZWZpX2hhbmRsZV90ICpo
YW5kbGVzOworICBncnViX2VmaV91aW50bl90IG51bV9oYW5kbGVzOworCisgIC8qIFByaW9y
IHRvIGVudW1lcmF0aW5nLCBtYWtlIHN1cmUgYWxsIEVGSSBkZXZpY2VzIGFyZSBjb25uZWN0
ZWQgKi8KKworICBoYW5kbGVzID0gZ3J1Yl9lZmlfbG9jYXRlX2hhbmRsZSAoR1JVQl9FRklf
QUxMX0hBTkRMRVMsCisJCQkJICAgIE5VTEwsIE5VTEwsICZudW1faGFuZGxlcyk7CisgIGZv
ciAoaSA9IDA7IGkgPCBudW1faGFuZGxlczsgaSsrKQorICAgICh2b2lkKSBncnViX2VmaV9j
b25uZWN0X2NvbnRyb2xsZXIoaGFuZGxlc1tpXSwgTlVMTCwgTlVMTCwgMSk7CiAKICAgZGV2
aWNlcyA9IG1ha2VfZGV2aWNlcyAoKTsKICAgaWYgKCEgZGV2aWNlcykKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9rZXJuL2VmaS9lZmkuYyBiL2dydWItY29yZS9rZXJuL2VmaS9lZmkuYwpp
bmRleCAxODg1OGMzMjcuLmJkZmZmM2RkMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL2VmaS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9lZmkuYwpAQCAtOTUsNiArOTUs
MTkgQEAgZ3J1Yl9lZmlfbG9jYXRlX2hhbmRsZSAoZ3J1Yl9lZmlfbG9jYXRlX3NlYXJjaF90
eXBlX3Qgc2VhcmNoX3R5cGUsCiAgIHJldHVybiBidWZmZXI7CiB9CiAKK2dydWJfZWZpX3N0
YXR1c190CitncnViX2VmaV9jb25uZWN0X2NvbnRyb2xsZXIgKGdydWJfZWZpX2hhbmRsZV90
IGNvbnRyb2xsZXJfaGFuZGxlLAorCQkJICAgICBncnViX2VmaV9oYW5kbGVfdCAqZHJpdmVy
X2ltYWdlX2hhbmRsZSwKKwkJCSAgICAgZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfcHJvdG9jb2xf
dCAqcmVtYWluaW5nX2RldmljZV9wYXRoLAorCQkJICAgICBncnViX2VmaV9ib29sZWFuX3Qg
cmVjdXJzaXZlKQoreworICBncnViX2VmaV9ib290X3NlcnZpY2VzX3QgKmI7CisKKyAgYiA9
IGdydWJfZWZpX3N5c3RlbV90YWJsZS0+Ym9vdF9zZXJ2aWNlczsKKyAgcmV0dXJuIGVmaV9j
YWxsXzQgKGItPmNvbm5lY3RfY29udHJvbGxlciwgY29udHJvbGxlcl9oYW5kbGUsCisJCSAg
ICAgZHJpdmVyX2ltYWdlX2hhbmRsZSwgcmVtYWluaW5nX2RldmljZV9wYXRoLCByZWN1cnNp
dmUpOworfQorCiB2b2lkICoKIGdydWJfZWZpX29wZW5fcHJvdG9jb2wgKGdydWJfZWZpX2hh
bmRsZV90IGhhbmRsZSwKIAkJCWdydWJfZWZpX2d1aWRfdCAqcHJvdG9jb2wsCmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oIGIvaW5jbHVkZS9ncnViL2VmaS9lZmkuaApp
bmRleCBmYzcyMzk2MmQuLjYyZGJkOTc4OCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Vm
aS9lZmkuaAorKysgYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCkBAIC0zMiw2ICszMiwxMSBA
QCBFWFBPUlRfRlVOQyhncnViX2VmaV9sb2NhdGVfaGFuZGxlKSAoZ3J1Yl9lZmlfbG9jYXRl
X3NlYXJjaF90eXBlX3Qgc2VhcmNoX3R5cGUsCiAJCQkJICAgICBncnViX2VmaV9ndWlkX3Qg
KnByb3RvY29sLAogCQkJCSAgICAgdm9pZCAqc2VhcmNoX2tleSwKIAkJCQkgICAgIGdydWJf
ZWZpX3VpbnRuX3QgKm51bV9oYW5kbGVzKTsKK2dydWJfZWZpX3N0YXR1c190CitFWFBPUlRf
RlVOQyhncnViX2VmaV9jb25uZWN0X2NvbnRyb2xsZXIpIChncnViX2VmaV9oYW5kbGVfdCBj
b250cm9sbGVyX2hhbmRsZSwKKwkJCQkJICBncnViX2VmaV9oYW5kbGVfdCAqZHJpdmVyX2lt
YWdlX2hhbmRsZSwKKwkJCQkJICBncnViX2VmaV9kZXZpY2VfcGF0aF9wcm90b2NvbF90ICpy
ZW1haW5pbmdfZGV2aWNlX3BhdGgsCisJCQkJCSAgZ3J1Yl9lZmlfYm9vbGVhbl90IHJlY3Vy
c2l2ZSk7CiB2b2lkICpFWFBPUlRfRlVOQyhncnViX2VmaV9vcGVuX3Byb3RvY29sKSAoZ3J1
Yl9lZmlfaGFuZGxlX3QgaGFuZGxlLAogCQkJCQkgICBncnViX2VmaV9ndWlkX3QgKnByb3Rv
Y29sLAogCQkJCQkgICBncnViX2VmaV91aW50MzJfdCBhdHRyaWJ1dGVzKTsKLS0gCjIuMzQu
MQoK
--------------acP7o4xL0TCJaV7kcykSn3v3--


--------------jgbBlSOxHACtaf2rS3FW5DGN--

--------------ssz38MhIy0eDn84h3JDKsYgm
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmH5DbIFAwAAAAAACgkQXRKQlPtuQyaU
RA//WKJB2nctmuuqn2PcssetwogxzWWYY0hOP32TSMXOSLyO8QxFAgMxJJE6+4Q81vyuedHLOaML
1FTUv0RKlND6dRx/KlE+rTxOmDic9QrKatM0oTt8i1zTGO0cLMaoNgHEX/21N9osU5fiVsyT+N+u
z2K2/U37I1aS7Oo5LuOHzkgM4/opawlbgh/1rkTzvcvj3muDsY/pm2mktpNxfR6m8+ibaRrubNuY
J4W1r4v/M+DYOQYh/LCylBRFpBDvQkFBoFZxxfE5MOBSwecHE8BWr3wu/PcZ97hrBdX0Eiap9iYr
ogDSAvImEcxkAaq2v5hKDttSxyw/+cIBMjDpDpEoZ2d4zSRemCZ7329jI7EINnOidVCU+yzStv1V
Kpp7lSmGVzlWufnC3PqQ1dP2OZ3FkpUss2slFhyC69PBCGqycH4quTLS7RGqOaLGCjAGkniyDgDS
4pJEVIvOyQ7f8xxOR9pUcDVGiSmR1OkDdU62YPf14ZZHw7R3weS2HMPiEqevEd8geWXnOD9aU80d
QqdxZmhaNiU/DWqGbefcoOqjdcTe+IwQuhUT3qmn8FK/1HfVCyF+clyYRtm8UwuGZql7+UKiYgg9
WGAc/q6/Euco+9dek64EQVQhszyB3/3BEsNNCABMBHW7fSAM0xmz96NQnOCH5SQIojOiM3D4yVx2
3M4=
=S5jM
-----END PGP SIGNATURE-----

--------------ssz38MhIy0eDn84h3JDKsYgm--


