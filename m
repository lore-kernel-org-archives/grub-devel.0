Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTeg8-0001H9-Ga
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2022 03:31:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36032)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1oTeg5-0001Dj-4V
 for grub-devel@gnu.org; Thu, 01 Sep 2022 03:31:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:54266)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1oTefu-0000Nu-VH
 for grub-devel@gnu.org; Thu, 01 Sep 2022 03:31:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1662017502;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UAseA+94UB5GvVhtaT5f0hMto+X0/VFQc6sCqf0QjJc=;
 b=JRk3+hNkjRVmQTdf4aS9BilY4ATJoy9vKVyZ2FhUFOswaU7mq9ViKBHdtraTQHxg9DJfzd
 Rv8WFgNB+rghGG/cWkT4ETC9NipjYhipWO9yWBFVK+bQi98mn3MBnkedMjD1iE6BEvCspk
 WhyMkd8OKUUbHY0czdTh/YOfYOrk3+4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-611-m8cHsfDHOiWAu03xXfaw_g-1; Thu, 01 Sep 2022 03:31:38 -0400
X-MC-Unique: m8cHsfDHOiWAu03xXfaw_g-1
Received: by mail-wm1-f71.google.com with SMTP id
 m22-20020a7bca56000000b003a652939bd1so500191wml.9
 for <grub-devel@gnu.org>; Thu, 01 Sep 2022 00:31:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=in-reply-to:from:references:cc:to:content-language:subject
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date;
 bh=UAseA+94UB5GvVhtaT5f0hMto+X0/VFQc6sCqf0QjJc=;
 b=HmsHXFJjKD4v+BJJh7K6gJTfjONNwWPOS9uTAqEB3CcP8ewxdC/dl2N7KLunowszvy
 O8VLrhOuLmuOTUAFp38oOBwS5AN1oSsR5MmwQqOb9I3PnuzRPUgXyVMAAuysPLXMcfOQ
 7SCu8LCj5dPI1l6XcznT4I6AnJ8FhCcKcDCJwVbNbMAyemBRshfAxU50tZxsaTQseKKB
 z9QtGf9nFKhqbWgROsCA6hMtsOCMlscnwxjpPxU/JX8X7X+OJFfRvBH/0MNnz0F4hZhF
 Yxhtr4bn6V5xrKKJLNPJRKcq4vhITMhxTnAqPNiqDFd+MAiaBNCLT5CVinisaYr4hYUP
 qUAQ==
X-Gm-Message-State: ACgBeo18GsnBYphXp06CCnyxs4dtb9J9MICh37r2zRqUfIAwsGpL1nWK
 RoE3zac4tUg4x8iZlhP10mDjTymO2/MMl271GFbSn/BfDC3KheGemqzxGCCTziRhbJ5eXOs/0ZY
 1H3sbb6GTWuY=
X-Received: by 2002:adf:f250:0:b0:226:cf7b:d5ba with SMTP id
 b16-20020adff250000000b00226cf7bd5bamr14339218wrp.570.1662017497502; 
 Thu, 01 Sep 2022 00:31:37 -0700 (PDT)
X-Google-Smtp-Source: AA6agR7b/Sm5rF7rJzhyPBm3Rh1ISLsV6POC58OTf5UsSblX5DojrUWeLM/60tk1suPSES+/anWP/Q==
X-Received: by 2002:adf:f250:0:b0:226:cf7b:d5ba with SMTP id
 b16-20020adff250000000b00226cf7bd5bamr14339210wrp.570.1662017497287; 
 Thu, 01 Sep 2022 00:31:37 -0700 (PDT)
Received: from [192.168.1.40] (82-64-217-13.subs.proxad.net. [82.64.217.13])
 by smtp.gmail.com with ESMTPSA id
 i2-20020a5d55c2000000b00226dd738b9dsm8771365wrw.46.2022.09.01.00.31.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 01 Sep 2022 00:31:36 -0700 (PDT)
Message-ID: <7fe96aac-eb8d-340e-2faa-ce0f751b7925@redhat.com>
Date: Thu, 1 Sep 2022 09:31:36 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.12.0
Subject: Re: efi: new 'connectefi' command
Content-Language: fr-FR
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220828145109.20ed3087@crass-HP-ZBook-15-G2>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
In-Reply-To: <20220828145109.20ed3087@crass-HP-ZBook-15-G2>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------lrS0msST3EUpI8EHEjuZLy6o"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 01 Sep 2022 07:31:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------lrS0msST3EUpI8EHEjuZLy6o
Content-Type: multipart/mixed; boundary="------------fzUZyf3RY0K8IHYr36pUIozH";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Message-ID: <7fe96aac-eb8d-340e-2faa-ce0f751b7925@redhat.com>
Subject: Re: efi: new 'connectefi' command
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220828145109.20ed3087@crass-HP-ZBook-15-G2>
In-Reply-To: <20220828145109.20ed3087@crass-HP-ZBook-15-G2>

--------------fzUZyf3RY0K8IHYr36pUIozH
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgR2xlbm4sDQoNClRoYW5rcyBmb3IgcmV2aWV3aW5nIHRoaXMuDQoNCkkgcmV3b3JrZWQg
dGhlIGZlYXR1cmUgYmFzZWQgb24geW91ciBjb21tZW50czoNCg0KLSB1c2VkIGdydWJfbGlz
dA0KDQotIHJlbmFtZWQgaW50byAiZWZpY29ubmVjdCINCg0KLSBhZGRlZCAiYWxsIiBvcHRp
b24NCg0KU2VlICJbUEFUQ0ggdjQgMS8yXSBsc2VmaTogZml4ZWQgbWVtb3J5IGxlYWtzICh1
bmNoYW5nZWQpIg0KDQphbmQgIltQQVRDSCB2NCAyLzJdIGVmaTogbmV3ICdlZmljb25uZWN0
JyBjb21tYW5kIg0KDQpSZW5hdWQuDQoNCkxlIDgvMjgvMjIgw6AgMjE6NTEsIEdsZW5uIFdh
c2hidXJuIGEgw6ljcml0wqA6DQo+IE9uIFR1ZSwgMTUgRmViIDIwMjIgMTQ6MDU6MjAgKzAx
MDANCj4gUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPiB3cm90ZToNCj4N
Cj4+IFRoaXMgc2V0IG9mIHBhdGNoZXMgZml4ZXMgYSBtZW1vcnkgbGVhayBpbiAnbHNlZmkn
IGNvbW1hbmQgYW5kDQo+PiBpbnRyb2R1Y2VzIGEgbmV3ICdjb25uZWN0ZWZpIHBjaXJvb3R8
c2NzaScgY29tbWFuZCB3aGljaCByZWN1cnNpdmVseQ0KPj4gY29ubmVjdHMgdGhlIGNvcnJl
c3BvbmRpbmcgRUZJIGhhbmRsZXMuDQo+IEkgdGhpbmsgYm90aCBvZiB0aGVzZSBwYXRjaGVz
IHdvdWxkIGJlIGdyZWF0IHRvIGdldCBpbiBiZWZvcmUgdGhlDQo+IHVwY29taW5nIGZlYXR1
cmUgZnJlZXplLiBJcyB0aGVyZSBpbnRlcmVzdCBpbiB1cGRhdGluZyB0aGVtIHRvIGdldCB0
aGVtDQo+IHdvcnRoeSBvZiBpbmNsdXNpb24/DQo+DQo+IEdsZW5uDQo+DQo+PiBUaGlzIGlz
IHJlcXVpcmVkIG9uIFZNV2FyZSB3aXRoIGVmaS5xdWlja0Jvb3QgZW5hYmxlZCB3aGVuIGNo
YWlubG9hZGluZw0KPj4gdG8gZ3J1YiBvbiB0aGUgaGFyZGRpc2sgZnJvbSBhIG5ldHdvcmsg
Ym9vdCwgb3RoZXJ3aXNlIG5vbmUgb2YgdGhlIGhhcmQNCj4+IGRpc2tzIGFyZSBmb3VuZCAo
YW5kIHNvbWV0aW1lcyB0aGUgaGFyZCBkaXNrIGlzIGZvdW5kIGJ1dCBub3QgdGhlDQo+PiB1
bmRlcm5lYXRoIHBhcnRpdGlvbnMpLg0KPj4NCj4+IFRoaXMgaXMgY2xvc2VseSByZWxhdGVk
IHRvIHRoZSBmb2xsb3dpbmcgcGF0Y2hzZXQ6DQo+PiBbUEFUQ0ggdjMgMS8yXSBzZWFyY2g6
IGZpeGVkIGJ1ZyBzdG9wcGluZyBpdGVyYXRpb24gd2hlbiAtLW5vLWZsb3BweSBpcyB1c2Vk
DQo+PiBbUEFUQ0ggdjMgMi8yXSBzZWFyY2g6IG5ldyAtLWVmaWRpc2stb25seSBvcHRpb24g
b24gRUZJIHN5c3RlbXMNCj4+DQo+Pg0KPj4NCj4+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fDQo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdA0K
Pj4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsDQo=

--------------fzUZyf3RY0K8IHYr36pUIozH--

--------------lrS0msST3EUpI8EHEjuZLy6o
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmMQX9gFAwAAAAAACgkQXRKQlPtuQybq
mRAAm8WzAiJoiBFINnifmNdtP3x8rpqS0YKqrvtm8I2VkC8BTBAKQA+RFYg7TPZ/Orqb6jI7/E8I
l3o/h8qemk5ZCCmOjHuJ0WQ28vBW4XurROYVXmkX8DL9lJDQOUsm6kfjN0Py6slDmVWa6bg/Qjih
PJTNtfnkvLH3G30MpDSJoXwjuQM2cg2iHATqE4MCekf39CuzhkJ/NQHQvjtAEQ+OEB3fQdRZ0tmg
kIDJVXNYstpQfZ+02nYdM6oAsKf1q06fpLrQYRMUPVai0SmIRZhZxBX0tYkWeDc1dr+aufRXkAU2
GNH/err+FiOitB1TRbaLbAam6SoDPacqxmDqG/tm4AcXL18klM5wdz6jUj2chKWCLz5dB8EJC6xK
mY8R6lHabi0LuczZkPHGg1oNc2XeDSVo+OISjDcFyGZ6UXoS6vsCJJm9bdOqnGiIJn0FCvzLiKqq
yJoSBqaR1P92SFkuWYV6hN/VMRLPTbTXCozLMqlcLnDTbVHpn5A3NL9yBo5ycOazyKUwcF+yQ+hs
nUOx7+biUazuYGUixO6qCXcL/dJMwThKyKVQ0Jz06pGDY5bjdZYbFck54X85cmtAhmokiRV2NHkE
xxySMKQgutTa9o5/B+wVMfRejED4CbQK8jTzPm/RcC38EtoV5XPe/zia4e46mQ23caT+cmqZ3wIi
GEc=
=eDdW
-----END PGP SIGNATURE-----

--------------lrS0msST3EUpI8EHEjuZLy6o--


