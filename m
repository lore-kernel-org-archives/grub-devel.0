Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHOBd-0002DA-Jy
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2022 05:57:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nHOBb-00029m-Fv
 for grub-devel@gnu.org; Tue, 08 Feb 2022 05:57:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:37894)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nHOBZ-00039R-Jb
 for grub-devel@gnu.org; Tue, 08 Feb 2022 05:57:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1644317841;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6VFpLeKjLeVRgLD2W5AVT1n5OErGAH6VuIKhZLAM9Lk=;
 b=BEsWw2nCzJC6GFwfDUdA749fJtXnzGdfABXxw5hZMn2+aO1zoS/c2tGghVlauZLMSWkwwo
 bUFdnhLG7aCBhlzBtR6SILbEJqview//W1c11eu1/3JJhbd6x8+O0il9JYLK6Bnx/fksfS
 IvsMmyDI9rSKOXHxiVh1BhRqqKnH8Qk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-389-ZSA6xIjCN_K3FTEY2eyZ3A-1; Tue, 08 Feb 2022 05:57:20 -0500
X-MC-Unique: ZSA6xIjCN_K3FTEY2eyZ3A-1
Received: by mail-wr1-f70.google.com with SMTP id
 k20-20020adfc714000000b001e305cd1597so3242057wrg.19
 for <grub-devel@gnu.org>; Tue, 08 Feb 2022 02:57:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:from:to:cc:references:in-reply-to;
 bh=6VFpLeKjLeVRgLD2W5AVT1n5OErGAH6VuIKhZLAM9Lk=;
 b=ranXDfcJc0ufaniU1oLikpQPO+fbF14VYoeU9eEpl4l1TeoHsgxLkyORBJ1Qv/5bQ3
 /EvF5w3uURyoFP7gh250zt+EyqsrbNBgFWC/ydkRg2xyfivYRMr1Z/xH3EjSYa9cVZXS
 w5/h1vUfWTg8zAwyFFvkJHvvOIdtIQL+WLy61+nEAgNGXcD9OkaSnO0Lioc7fLTZRbL8
 NxiDMmLj+pDn4e8YWICndz0NzYo5H5nj6Qsf3cJ1Ql2eRRzgH0lLY3JSPZL/di/AkBZN
 KOSyC5v72TTuXHbiDb2KyH6tW7e0p/Dwb1KrPHXaCsfsCTJ5mP42agiLDiD1RUeIjhg6
 Hxqg==
X-Gm-Message-State: AOAM531UQWmiSZJ5DBod1LHiG3ZPbvP+nulY7HuibPQYmCACWMxXjRdb
 chNrGjhRflchbSCC04Al3g3VIEQkqlHYhigg99AWfaGM5EveJUNEwQ9mvPWA4YDUMjyzzedMFxl
 O4xduZ7rkFaObiTEJY3PAjSvUkorcrYK1Qa8Rs1TIeMt03WSdS/Ff+0rFYNSn2b0=
X-Received: by 2002:a1c:4e0c:: with SMTP id g12mr526397wmh.67.1644317839112;
 Tue, 08 Feb 2022 02:57:19 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwdg2lKUmxxEMQk7PQsMOVWf0fylgDFtHUMguwewF8ctT0xNjvw/ovb+OoyxCXAyn+l6wMtng==
X-Received: by 2002:a1c:4e0c:: with SMTP id g12mr526379wmh.67.1644317838787;
 Tue, 08 Feb 2022 02:57:18 -0800 (PST)
Received: from [192.168.1.40] (82-64-217-13.subs.proxad.net. [82.64.217.13])
 by smtp.gmail.com with ESMTPSA id bh19sm1815573wmb.1.2022.02.08.02.57.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Feb 2022 02:57:18 -0800 (PST)
Message-ID: <7c393933-413a-ce0e-6b54-6b35269fa318@redhat.com>
Date: Tue, 8 Feb 2022 11:57:17 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Subject: Re: [PATCH] efi: make sure EFI disk controllers are connected when,
 discovering devices
Content-Language: fr-FR
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
References: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>
In-Reply-To: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------wGHomDiHhKKxBOWAQisykQgy"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 08 Feb 2022 10:57:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------wGHomDiHhKKxBOWAQisykQgy
Content-Type: multipart/mixed; boundary="------------kEJVN72iHXKAMaznAnc0HS92";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <7c393933-413a-ce0e-6b54-6b35269fa318@redhat.com>
Subject: Re: [PATCH] efi: make sure EFI disk controllers are connected when,
 discovering devices
References: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>
In-Reply-To: <f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com>

--------------kEJVN72iHXKAMaznAnc0HS92
Content-Type: multipart/alternative;
 boundary="------------Za5FhEDQXRYP2FRzvLr50k5j"

--------------Za5FhEDQXRYP2FRzvLr50k5j
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

UGxlYXNlIGlnbm9yZSwgcmVzZW50IHByb3Blcmx5IHVzaW5nIGEgZ2l0IHNlbmQtZW1haWwg
Y29tbWFuZC4NCg0KTGUgMi8xLzIyIMOgIDExOjM4LCBSZW5hdWQgTcOpdHJpY2ggYSDDqWNy
aXTCoDoNCj4NCj4gV2hlbiBlZmkucXVpY2tib290IGlzIGVuYWJsZWQgb24gVk1XYXJlICh3
aGljaCBpcyB0aGUgZGVmYXVsdCBmb3IgDQo+IGhhcmR3YXJlIHJlbGVhc2UgMTYgYW5kIGxh
dGVyKSwgaXQgbWF5IGhhcHBlbiB0aGF0IG5vdCBhbGwgRUZJIGRldmljZXMgDQo+IGFyZSBj
b25uZWN0ZWQuDQo+DQo+IER1ZSB0byB0aGlzLCBicm93c2luZyB0aGUgZGV2aWNlcyBpbiBt
YWtlX2RldmljZXMoKSBqdXN0IGZhaWxzIHRvIGZpbmQgDQo+IGRldmljZXMsIGluIHBhcnRp
Y3VsYXIgcGFydGl0aW9ucyBmb3IgYSBnaXZlbiBkaXNrLg0KPiBUaGlzIHR5cGljYWxseSBo
YXBwZW5zIHdoZW4gbmV0d29yayBib290aW5nLCB0aGVuIHRyeWluZyB0byBjaGFpbmxvYWQg
DQo+IHRvIGxvY2FsIGRpc2sgKHRoaXMgaXMgdXNlZCBpbiBkZXBsb3ltZW50IHRvb2xzIHN1
Y2ggYXMgUmVkIEhhdCANCj4gU2F0ZWxsaXRlKS4NCj4NCj4gVGhpcyBwYXRjaCBtYWtlcyBz
dXJlIGFsbCBjb250cm9sbGVycyBhcmUgY29ubmVjdGVkIGJlZm9yZSBlbnVtZXJhdGluZyAN
Cj4gdGhlIGRpc2tzLg0KPg0KPiBJdCBibGluZGx5IGNhbGxzIHRoZSBFRkkgQ29ubmVjdENv
bnRyb2xsZXIgZnVuY3Rpb24gd2l0aCByZWN1cnNpdmUgDQo+IG9wdGlvbiBhbmQganVzdCBp
Z25vcmVzIHRoZSByZXN1bHQsIHdoaWNoIGlzIDAgKEVGSV9TVUNDRVNTKSBvciAxNCANCj4g
KEVGSV9OT1RfRk9VTkQpIHdoZW4gdGhlIGhhbmRsZSBpcyBub3QgYSBjb250cm9sbGVyLg0K
Pg0KPiBFeGFtcGxlIG9mICJncnViLmNmZyIgZmlsZSB1c2VkIHRvIGNoYWlubG9hZCB3aGVu
IHN5c3RlbSBib290cyBvdmVyIA0KPiB0aGUgbmV0d29yazoNCj4NCj4gfn5+DQo+DQo+IG1l
bnVlbnRyeSAnQ2hhaW5sb2FkIEdydWIyIEVGSSBmcm9tIEVTUCcgLS1pZCBsb2NhbCB7DQo+
ICDCoCB1bnNldCByb290DQo+ICDCoCBzZWFyY2ggLS1maWxlIC0tbm8tZmxvcHB5IC0tZWZp
ZGlzay1vbmx5IC0tc2V0PXJvb3QgL0VGSS9CT09UL0JPT1RYNjQuRUZJDQo+ICDCoCBpZiBb
IC1mICgkcm9vdCkvRUZJL0JPT1QvZ3J1Yng2NC5lZmkgXTsgdGhlbg0KPiAgwqDCoMKgIGNo
YWlubG9hZGVyICgkcm9vdCkvRUZJL0JPT1QvZ3J1Yng2NC5lZmkNCj4gIMKgIGVsaWYgWyAt
ZiAoJHJvb3QpL0VGSS9yZWRoYXQvc2hpbXg2NC5lZmkgXTsgdGhlbg0KPiAgwqDCoMKgIGNo
YWlubG9hZGVyICgkcm9vdCkvRUZJL3JlZGhhdC9zaGlteDY0LmVmaQ0KPiAgwqAgZWxpZiBb
IC1mICgkcm9vdCkvRUZJL3JlZGhhdC9ncnVieDY0LmVmaSBdOyB0aGVuDQo+ICDCoMKgwqAg
Y2hhaW5sb2FkZXIgKCRyb290KS9FRkkvcmVkaGF0L2dydWJ4NjQuZWZpDQo+ICDCoCBmaQ0K
PiB9DQo+DQo+IH5+fg0KPg0KPiBUaGlzIHBhdGNoIGhhcyBiZWVuIHRlc3RlZCBvbiBRRU1V
L0tWTSBzeXN0ZW1zIChmb3Igbm9uIHJlZ3Jlc3Npb24pIA0KPiBhbmQgVk1XYXJlIFZNcyAo
YXQgaGFyZHdhcmUgbGV2ZWwgNi43IGFuZCA3LjB1Miwgd2l0aCBhbmQgd2l0aG91dCANCj4g
cXVpY2tib290IGZvciBmdW5jdGlvbmFsaXR5IHRlc3RpbmcpLg0KPg0KPg0K
--------------Za5FhEDQXRYP2FRzvLr50k5j
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body>
    <p>Please ignore, resent properly using a git send-email command.<br>=

    </p>
    <div class=3D"moz-cite-prefix">Le 2/1/22 =C3=A0 11:38, Renaud M=C3=A9=
trich a
      =C3=A9crit=C2=A0:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:f9cf1436-29dc-c760-a5a4-20e9703336eb@redhat.com">
      <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DU=
TF-8">
      <p>When efi.quickboot is enabled on VMWare (which is the default
        for hardware release 16 and later), it may happen that not all
        EFI devices are connected.</p>
      <p>Due to this, browsing the devices in make_devices() just fails
        to find devices, in particular partitions for a given disk.<br>
        This typically happens when network booting, then trying to
        chainload to local disk (this is used in deployment tools such
        as Red Hat Satellite).<br>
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
      <pre>=C2=A0 search --file --no-floppy --efidisk-only --set=3Droot /=
EFI/BOOT/BOOTX64.EFI</pre>
      <pre>=C2=A0 if [ -f ($root)/EFI/BOOT/grubx64.efi ]; then</pre>
      <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/BOOT/grubx64.efi</p=
re>
      <pre>=C2=A0 elif [ -f ($root)/EFI/redhat/shimx64.efi ]; then</pre>
      <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/shimx64.efi<=
/pre>
      <pre>=C2=A0 elif [ -f ($root)/EFI/redhat/grubx64.efi ]; then</pre>
      <pre>=C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/grubx64.efi<=
/pre>
      <pre>=C2=A0 fi</pre>
      <pre>}</pre>
      <p>~~~</p>
      <p>This patch has been tested on QEMU/KVM systems (for non
        regression) and VMWare VMs (at hardware level 6.7 and 7.0u2,
        with and without quickboot for functionality testing).</p>
      <p><br>
      </p>
    </blockquote>
  </body>
</html>
--------------Za5FhEDQXRYP2FRzvLr50k5j--


--------------kEJVN72iHXKAMaznAnc0HS92--

--------------wGHomDiHhKKxBOWAQisykQgy
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmICTI0FAwAAAAAACgkQXRKQlPtuQyZX
qw//fEXLwBWbrCKP8O6+r8j0Cf/ipjf3iU13+muvPfTrIfYJZGObRxBMI+aGso+p6T43SAT46ikF
oCq/YDdoSdUwOALKG9r1olvjTDk4X/q9h/45BKSupxl70+Ypgd/Tydji3AqGI5F5RnV9GwZW235a
xhYN9Yquda0X7mS8zDUehf7rq6xKPbqHD655fWb9GuVFCuNInE6gdlCNH3ODLRi1yRUUkGSHwXp5
/5oz4Rvb2sM2MXeoR50sF5TKw2hnir0r/w1iwkp0OS1mTtyvTi+pHE3kDtVPMfp1Qe0G1E3Oad5m
UmVxxg8cI7kFXTuBM+EvfqzIvRoHQPKChyyReXtvr6fkqFKj/gRauhqKcG3nFN71gyGk62QoOJf6
p5C7gEqYUwiSKT1wxmmpDTTxOACzwxFttSYbQRWbNlqLCo0HXzyrAPYetnEwJlIcLataHC0Kqob5
q83Tt15Cu3hb1+r8YEK99EAEAUqbaIA/flH1cp7gLSFW6PBmGCvbJyQ6gt9VevYRmI/Z0la2aMrm
n27houqIhxsdKjZJ8iwx8OOfYzG+PQp7KLSHi1V9j37yikIz6nMLDAiYpYiTT76wGIIUTcVWhgd2
YjqjOAxyJPMT5iFM7yPqNlOesKW9Clq5em1ilhjO5UiiChr9e/Q8BB0JH3NImuHVLh0CfOFydWqm
S+0=
=WnPa
-----END PGP SIGNATURE-----

--------------wGHomDiHhKKxBOWAQisykQgy--


