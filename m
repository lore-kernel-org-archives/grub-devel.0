Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNbWa-0000k4-C8
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 09:24:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNbWU-0000cp-C3
 for grub-devel@gnu.org; Fri, 25 Feb 2022 09:24:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:59142)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNbWP-0005R3-VP
 for grub-devel@gnu.org; Fri, 25 Feb 2022 09:24:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645799076;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lgKKHx9Bg7blVOqzSyDiTgreR0ofjyFc/fVuvopQTGI=;
 b=MOdnLrEKLD4eGIUE6+TAon7wmkvRDCakHBenIsefIQ0s8f5UsvPOPFTfYyAbqyNoTjfTAh
 QY1OBplggfMykW6Ru1zD1e7HGfrBjt7KGZ9s2wl80D/uEtojP37yhOaHqIFwLTsxbXTss/
 gvE60Rs8PjlVlrt+1nDdX3vYU+OMKt4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-611-uCd2H7iSNWq92k2SB0ohpw-1; Fri, 25 Feb 2022 09:24:34 -0500
X-MC-Unique: uCd2H7iSNWq92k2SB0ohpw-1
Received: by mail-wm1-f69.google.com with SMTP id
 f189-20020a1c38c6000000b0037d1bee4847so1613460wma.9
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 06:24:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to;
 bh=lgKKHx9Bg7blVOqzSyDiTgreR0ofjyFc/fVuvopQTGI=;
 b=BdsFrcsrfUsyKplG2qcy561iwBP0nhSKULQEGlBnRfUjIxmwAxCsv0d9RrWkJeVW8y
 HaE5W1fsbYyfz8DXKvQ1QM2I+39L131XW/GKruJitz5hf+J/8w3hhvaBkHqexR1vjXBm
 MyDI3+g+5vv8hnd2JAn863xUcP4DQp0q8ZVpS/qfTpFvIwXHW2NEnbCk+9uJIRMf4pqd
 0V8YfhJp0a4h4RtdNE//oGCfMHAf0g/X9hPzda7j9G0Esv+Vaynro2YfAAz10/oC2FiV
 w4JGzcFslmZYtsbA6FlGF2uxj4kl885GF9ggq26rZlBCI1mS7Hb8pXPrhnrbCqLdDCi9
 EzoA==
X-Gm-Message-State: AOAM531LX9jcADxdFxtBYo3xRo0OlbjAxPMrIoK0GA7D5itt9kMtX3/e
 yY3fHzCBIRG/UTlgc7s7aPDd2wtr4u4iQlfszanNhvhJWYIg6XcmRP9bfESpwwGljxqGHtD3EJq
 FAQYaRzQhKiamaBWm9y7b+S50mbtirSnlPnFfQxOdCFJjlFbhu19UrAPMMuOCpjs=
X-Received: by 2002:a1c:6a18:0:b0:380:dec5:7f05 with SMTP id
 f24-20020a1c6a18000000b00380dec57f05mr3010778wmc.129.1645799072906; 
 Fri, 25 Feb 2022 06:24:32 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxxYHv6u4YwMD4hs1AL/39gP9YP2f6XBbKsavmuDWpi+snCTZJckeirA2LCj7XP2g25gKxdtg==
X-Received: by 2002:a1c:6a18:0:b0:380:dec5:7f05 with SMTP id
 f24-20020a1c6a18000000b00380dec57f05mr3010755wmc.129.1645799072608; 
 Fri, 25 Feb 2022 06:24:32 -0800 (PST)
Received: from [192.168.1.29] (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51]) by smtp.gmail.com with ESMTPSA id
 q17-20020adfea11000000b001e308004bffsm2499846wrm.8.2022.02.25.06.24.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Feb 2022 06:24:31 -0800 (PST)
Message-ID: <adf6d8dd-bcba-0335-df5b-635fdbc75549@redhat.com>
Date: Fri, 25 Feb 2022 15:24:30 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH v3 1/2] lsefi: fixed memory leaks
Content-Language: fr-FR
To: grub-devel@gnu.org
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220215130522.88835-2-rmetrich@redhat.com>
 <20220224193943.nn3medi6ndbnv52o@tomti.i.net-space.pl>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
In-Reply-To: <20220224193943.nn3medi6ndbnv52o@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------aB5Di0v0HLjKIlXjByTU3HHr"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 25 Feb 2022 14:24:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------aB5Di0v0HLjKIlXjByTU3HHr
Content-Type: multipart/mixed; boundary="------------c6YahG839nEe5GprW5SF06nA";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Message-ID: <adf6d8dd-bcba-0335-df5b-635fdbc75549@redhat.com>
Subject: Re: [PATCH v3 1/2] lsefi: fixed memory leaks
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220215130522.88835-2-rmetrich@redhat.com>
 <20220224193943.nn3medi6ndbnv52o@tomti.i.net-space.pl>
In-Reply-To: <20220224193943.nn3medi6ndbnv52o@tomti.i.net-space.pl>

--------------c6YahG839nEe5GprW5SF06nA
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

UmlnaHQsIHNvcnJ5IGZvciB0aGF0IQ0KDQpUaGUgcGF0Y2ggd2FzIGJyb3VnaHQgaW4gUkgg
Z3J1YiAoZ2l0QGdpdGh1Yi5jb206cmhib290L2dydWIyLmdpdCkgYnkgDQpwam9uZXMgaW4g
MjAxNzoNCg0KY29tbWl0IGM5MjVhYmYyNDYyZTMwYWM3NmNiYTc2MGU3MjdmYjk1M2RhZjFh
ZWINCkF1dGhvcjogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPg0KRGF0ZTrCoMKg
IFRodSBKdW4gMSAwOTo1OTo1NiAyMDE3IC0wNDAwDQoNCiDCoMKgwqAgQWRkIGdydWJfZWZp
X2FsbG9jYXRlX3Bvb2woKSBhbmQgZ3J1Yl9lZmlfZnJlZV9wb29sKCkgd3JhcHBlcnMuDQoN
CiDCoMKgwqAgU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29t
Pg0KDQoNCkxlIDIvMjQvMjIgw6AgMjA6MzksIERhbmllbCBLaXBlciBhIMOpY3JpdMKgOg0K
PiBPbiBUdWUsIEZlYiAxNSwgMjAyMiBhdCAwMjowNToyMVBNICswMTAwLCBSZW5hdWQgTcOp
dHJpY2ggd3JvdGU6DQo+PiBTaWduZWQtb2ZmLWJ5OiBSZW5hdWQgTcOpdHJpY2ggPHJtZXRy
aWNoQHJlZGhhdC5jb20+DQo+PiAtLS0NCj4+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9s
c2VmaS5jIHwgNCArKysrDQo+PiAgIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykN
Cj4+DQo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jDQo+PiBpbmRleCBkMWNlOTlhZjQuLmIx
ZjJkNDY5NSAxMDA2NDQNCj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmku
Yw0KPj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jDQo+PiBAQCAtMTM2
LDggKzEzNiwxMiBAQCBncnViX2NtZF9sc2VmaSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwNCj4+ICAgCQkJICh1bnNpZ25lZCkgcHJvdG9jb2xzW2pd
LT5kYXRhNFs3XSk7DQo+PiAgIAl9DQo+Pg0KPj4gKyAgICAgIGlmIChwcm90b2NvbHMpDQo+
PiArCWdydWJfZWZpX2ZyZWVfcG9vbCAocHJvdG9jb2xzKTsNCj4gVGhlIGdydWJfZWZpX2Zy
ZWVfcG9vbCgpIGRvZXMgbm90IGV4aXN0IGluIHVwc3RyZWFtLiBJIHRoaW5rIHdlIGFyZQ0K
PiBtaXNzaW5nIGEgcGF0Y2ggZnJvbSBkb3duc3RyZWFtLg0KPg0KPiBEYW5pZWwNCj4NCj4g
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCj4gR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QNCj4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+IGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwNCg==

--------------c6YahG839nEe5GprW5SF06nA--

--------------aB5Di0v0HLjKIlXjByTU3HHr
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmIY5p4FAwAAAAAACgkQXRKQlPtuQya2
SQ//aUwjBNbv9omRU7wl/iFTQ0hAMI3vMtzEfYbwUXxTq7YYtY19xqz4T8FTK/GTSQffmmL04rI9
NFXj/Db8rDrnoMkWdkUC1ObfXSABgLRs7aUCalNcP+i6WP1oTXVBCsvfblEE1Rn9wJrsPpWlwFRE
yewLJ5A72Oe88HeSXPtUWNgNoWiH1pfCc12bfIb/JmRl/8q63zcYGcrY8MhqBnYe6Akqs5HUN0r+
JGEOvzvXMeB5MkCbA6Osi9fA9qnxiJwiX0FNpJ8wnA38RRZXCFhZBqhH8dq8eGuQiGZdOF8bkMEa
wvz49gYESgKvrxezECUZ56dJd/e73DlndgifYqUo1T5zSOOCh1dpfoXrUSZRWaYH7XV7lZhFgLCa
ei5Cy4q0JSHyNE2LVSlJPBRzjc4bcp/rg6OAt9vOfXeRVfcGIvuI3zqJs1tMjm1R6sav2b3o/7nO
lxfff+Km79bPXhi629l+DxvIrnAcZ87gd5cwD1aQiE3xrkY3tBtyClFOslLJzgiO2MjYgd+ANNmA
8Yw9EJnZJZA+7pR7MEh0tLu1iK9Rj4wjyjTJQwTvDP0g7dhIEkQ8lQfXj7SAXwPOWnA8zUWdmwLG
mplEy0tEwpogGzRLLe4rOr27NV+j30RT7BObdayPreihVdBOIh3ZID5HJ170Omo1eT04zxakDlt5
0pM=
=Jur0
-----END PGP SIGNATURE-----

--------------aB5Di0v0HLjKIlXjByTU3HHr--


