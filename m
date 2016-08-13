Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYUiP-0003R9-RJ
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2016 04:54:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1bYUiM-0003R1-Qg
	for grub-devel@gnu.org; Sat, 13 Aug 2016 04:54:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1bYUiJ-000320-Kg
	for grub-devel@gnu.org; Sat, 13 Aug 2016 04:54:46 -0400
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:37192)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <pete@akeo.ie>)
	id 1bYUiJ-00031u-BR
	for grub-devel@gnu.org; Sat, 13 Aug 2016 04:54:43 -0400
Received: by mail-wm0-x235.google.com with SMTP id i5so15654054wmg.0
	for <grub-devel@gnu.org>; Sat, 13 Aug 2016 01:54:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=to:from:subject:message-id:date:user-agent:mime-version;
	bh=MI+FfVGUv5mLa+rJRPlisg3/a6C3+enpAvsm8s6USl4=;
	b=M92hPvwLetmkErgimn3NQObjK7PNI3wV2WpZRxhpBG/ugL2xTyAySIwdyZOlW3qLXi
	vapAQ6PddzwxqtAGRbZalfe0Lg5Fcdt7Ei1qvKQOv4eqpVYy5/c1qs9zqRvW19hlVKaN
	LffftR2wRa5riZWrgF5BdtEemyZq72gnRaRny6MJ96tega4Jv2ezcO2dvrzH5nuHspdm
	kOH2LZ8J/4Rijsx5PUOGr00SnLFbdJIuCnMxLxpKSiyLkP/bACjf6wCRbItt1mbewCOp
	8mvCW/D0T865vhhXtq5eXokXOJ5MzRmAxumFVgaILwiRsMSNkfF0QVt/qjKQc4IjZcyb
	F/hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version;
	bh=MI+FfVGUv5mLa+rJRPlisg3/a6C3+enpAvsm8s6USl4=;
	b=mZ7+8OUoSLqz0kHKIUSXyY5eeFcjPe7YrnCuTAxzhPSpPBgBFhgRJejnbcHKMVixbg
	bbheTvQZPwde2gHCZkXzzxbPYKiA7NCsJ+n+PGh9TkKOA44lTxOC/jycZ+QyCFyh8pbi
	Fk/7Ps3/hn4GSdDspUbKjXNmZ3VNK2rD0IcVzavO3ubGnawrdOFM3mt0xbmvUU7A9tUY
	ujPIdbXp7BvBfpyvyjKJ5SzMy40TQN5yjTUKsdV8w08ealOxRryTIGPixGubVi4lJrGn
	TagAOkO6Ic97nUBf/Bbr5D5CaNxeGc8x7PdMATBdqqy+Q+lPKezezb6XdETEN2eHH0j9
	IDmw==
X-Gm-Message-State: AEkooutXEpnaRCyCNwSKgHnhe3ttf7hcWOOuDuHjgFebse6y18FrCS2Dzs6lK1m7UMFCHQ==
X-Received: by 10.194.172.165 with SMTP id bd5mr19622722wjc.33.1471078469038; 
	Sat, 13 Aug 2016 01:54:29 -0700 (PDT)
Received: from [192.168.0.11] (gge44-1-78-198-200-53.fbx.proxad.net.
	[78.198.200.53]) by smtp.googlemail.com with ESMTPSA id
	v189sm6187150wmv.12.2016.08.13.01.54.28 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 13 Aug 2016 01:54:28 -0700 (PDT)
To: grub-devel@gnu.org
From: Pete Batard <pete@akeo.ie>
Subject: [PATCH] Add missing va_end() to xasprintf() in grub-emu
Message-ID: <57AEE043.4010600@akeo.ie>
Date: Sat, 13 Aug 2016 10:54:27 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:38.0) Gecko/20100101
	Thunderbird/38.7.2
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="------------040809010509030005090208"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Sat, 13 Aug 2016 08:54:47 -0000

This is a multi-part message in MIME format.
--------------040809010509030005090208
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I believe there's an unbalanced va_start/va_end pair in grub-emu.
This patch fixes it.

Regards,

/Pete

--------------040809010509030005090208
Content-Type: text/plain; charset=UTF-8;
 name="Add-missing-va_end-to-xasprintf-in-grub-emu.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="Add-missing-va_end-to-xasprintf-in-grub-emu.patch"

RnJvbSAwZWQ2NWFiZDAwOWI3OTk1NWM4NTc4YmZiNDBjYzMzZTUxZTQ2M2FlIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgpEYXRl
OiBTYXQsIDEzIEF1ZyAyMDE2IDEwOjUxOjM0ICswMjAwClN1YmplY3Q6IFtQQVRDSF0gQWRk
IG1pc3NpbmcgdmFfZW5kKCkgdG8geGFzcHJpbnRmKCkgaW4gZ3J1Yi1lbXUuCgotLS0KIGdy
dWItY29yZS9rZXJuL2VtdS9taXNjLmMgfCAxICsKIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VtdS9taXNjLmMgYi9ncnVi
LWNvcmUva2Vybi9lbXUvbWlzYy5jCmluZGV4IGQzNjFmZWIuLjc2NjYxMzMgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9rZXJuL2VtdS9taXNjLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZW11
L21pc2MuYwpAQCAtMTI3LDYgKzEyNyw3IEBAIHhhc3ByaW50ZiAoY29uc3QgY2hhciAqZm10
LCAuLi4pCiAgIAogICB2YV9zdGFydCAoYXAsIGZtdCk7CiAgIHJlc3VsdCA9IGdydWJfeHZh
c3ByaW50ZiAoZm10LCBhcCk7CisgIHZhX2VuZCAoYXApOwogICBpZiAoIXJlc3VsdCkKICAg
ICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oIm91dCBvZiBtZW1vcnkiKSk7CiAgIAotLSAK
Mi44LjEud2luZG93cy4xCgo=
--------------040809010509030005090208--

