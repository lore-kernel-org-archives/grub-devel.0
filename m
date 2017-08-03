Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddIia-0002L1-7L
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiV-0002G9-08
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiU-0006HF-44
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:18 -0400
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:35550)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1ddIiT-0006GU-Uh
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:18 -0400
Received: by mail-wm0-x230.google.com with SMTP id m85so19530919wma.0
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:11:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=from:subject:to:message-id:date:user-agent:mime-version
	:content-language;
	bh=mU3XnTNdYFxu2ZqvWc6Dfp/UodIlNcPDSk2TewU0nws=;
	b=TGEIslqc8JlX31djGfSU9oVFkHADOJUURQ2BMhiNuyd0NnF7M0yq1DUmjLzqwY+yWd
	JpkkqVBnwtxqAuBdsFcT41KnLNj4pQPqPTQ5GMEVIWJPB1n1k2M7I2YcbD15R2v5i4N5
	TWYIUr8P+QmnozsFi8VJ3dPQTHrkKWFmKOXd13COyNtfbSiy+2BDJqZBtjn1bvBAoVRc
	WrybDxufq1ZiPq+GhLDzNZ+s8iZ7eKeJL9Ejycx56Zb3adJwH3NV+davwRWnzwoHuOsu
	75hwPQvh7zTt/PZ/YVXno0SLBZarQQHQc1Hqm5b5Wg+XPz2MZtb+C+1Vk7iJkK1tgqXV
	fibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:subject:to:message-id:date:user-agent
	:mime-version:content-language;
	bh=mU3XnTNdYFxu2ZqvWc6Dfp/UodIlNcPDSk2TewU0nws=;
	b=ptW2ocvhWa0dNBzI3mvH/9nTUXTzbiMEe2uv3AQVUHJKnVNrIFClhHEDQk/81P0jxY
	UxhJid0wKLOxTzqFw9vxw+Vojs+2SU6RaPognXwWt3BQRQJfQFJdtxR99YW08E/mbNKA
	BsDn7NijzQ23IZ7Gy1HecEpkiWigeFn3T0e+X+pXF6n0DH8I+Fzy78R6/tNBPP4g+D87
	RS0ODzqgcWs/jmJFq1i6vtGz2XUU3xanCssp5mPcmTMDvgmStcJOM474hNygLSy/LoSm
	8Bhz0tSE6Dqd7tmIt1kkPeFS9AMTQ1GvBR2pcVA6G9woN+x47IQh/A5dTLdwgV5qTPCf
	LB+Q==
X-Gm-Message-State: AIVw1135X8Fx9c9eysv33CasCrpk7O0uDZEKh7m/08xzMAiEAuXRSbmM
	Xb1Csb3jME2rhT3zB3sE5Q==
X-Received: by 10.80.130.2 with SMTP id 2mr2346192edf.233.1501776676793;
	Thu, 03 Aug 2017 09:11:16 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.49.69])
	by smtp.googlemail.com with ESMTPSA id
	c56sm1447386ede.21.2017.08.03.09.11.15 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 09:11:16 -0700 (PDT)
From: Pete Batard <pete@akeo.ie>
Subject: [PATCH 2/3] crypto: switch nonstandard escape sequence to its hex
	value
To: grub-devel@gnu.org
Message-ID: <8547b92e-8df0-63a5-25bb-29a85921f418@akeo.ie>
Date: Thu, 3 Aug 2017 17:11:15 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="------------E0F295B05097637974515501"
Content-Language: en-GB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Aug 2017 16:11:23 -0000

This is a multi-part message in MIME format.
--------------E0F295B05097637974515501
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Regards,

/Pete

--------------E0F295B05097637974515501
Content-Type: text/plain; charset=UTF-8;
 name="0002-crypto-switch-nonstandard-escape-sequence-to-its-hex.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename*0="0002-crypto-switch-nonstandard-escape-sequence-to-its-hex.pa";
 filename*1="tch"

RnJvbSAzNjYwMzQ2NTMwYjVjYjM5YzgxZTcxZGJmYjQ4OGM4MzE1YWE4Yjc4IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgpEYXRl
OiBUaHUsIDMgQXVnIDIwMTcgMTY6MTY6NDMgKzAxMDAKU3ViamVjdDogW1BBVENIIDIvM10g
Y3J5cHRvOiBzd2l0Y2ggbm9uc3RhbmRhcmQgZXNjYXBlIHNlcXVlbmNlIHRvIGl0cyBoZXgK
IHZhbHVlCgoqICdcZScgaXMgbm90IGluIHRoZSBDIHN0YW5kYXJkIGFuZCBwcm9kdWNlcyBh
biBlcnJvciB3aXRoIHNvbWUgY29tcGlsZXJzLgotLS0KIGdydWItY29yZS9saWIvY3J5cHRv
LmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYyBiL2dydWItY29y
ZS9saWIvY3J5cHRvLmMKaW5kZXggNjgzYThhYS4uNjIwZDQzOSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xpYi9jcnlwdG8uYworKysgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCkBAIC00
NjIsNyArNDYyLDcgQEAgZ3J1Yl9wYXNzd29yZF9nZXQgKGNoYXIgYnVmW10sIHVuc2lnbmVk
IGJ1Zl9zaXplKQogICAgICAgaWYgKGtleSA9PSAnXG4nIHx8IGtleSA9PSAnXHInKQogCWJy
ZWFrOwogCi0gICAgICBpZiAoa2V5ID09ICdcZScpCisgICAgICBpZiAoa2V5ID09IDB4MUIp
CiAJewogCSAgY3VyX2xlbiA9IDA7CiAJICBicmVhazsKQEAgLTQ4Nyw3ICs0ODcsNyBAQCBn
cnViX3Bhc3N3b3JkX2dldCAoY2hhciBidWZbXSwgdW5zaWduZWQgYnVmX3NpemUpCiAgIGdy
dWJfeHB1dHMgKCJcbiIpOwogICBncnViX3JlZnJlc2ggKCk7CiAKLSAgcmV0dXJuIChrZXkg
IT0gJ1xlJyk7CisgIHJldHVybiAoa2V5ICE9IDB4MUIpOwogfQogI2VuZGlmCiAKLS0gCjIu
OS4zLndpbmRvd3MuMgoK
--------------E0F295B05097637974515501--

