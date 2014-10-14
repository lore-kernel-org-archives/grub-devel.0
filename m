Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xe4z7-0005nl-Kj
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 12:30:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe4yz-0005mA-1d
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:30:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe4ys-0002wC-UO
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:29:56 -0400
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:65303)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe4ys-0002vy-KL
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:29:50 -0400
Received: by mail-lb0-f182.google.com with SMTP id z11so8585367lbi.13
	for <grub-devel@gnu.org>; Tue, 14 Oct 2014 09:29:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=RYSnhXpqcjAfFESGPRQNPR+e6g+BdSjqISXhrGH2vW4=;
	b=TnM5cETJN8aZ5RwgsxbwIsydEOmg0u5I6EzbsT8cxnibolvn9lOCI4AKboJP2wrMQE
	U8oZWfvMp536rxR8Mqabuc2n97IuX1CY0WT0AaTQ9iOduV8hT40uFDr2mK62sntXR8zI
	bWrl6STO04kSe5hjyQwTKKrpT/FJtUTeb3arIm3PgQjit4Fr5o/eFhOGaa1ydDrrPcA+
	IHbbsyF7MWSTmeyuCh7k06jx7MPkWOvX6M3JFqRs0t+KIt87JWRI/ymGMFn9Re/jMRYL
	psdNqOGSFKaI+/S1kHTHJR3BPL3xK8MCf2ayOULYfQV7gEXquhC+DHF1oS9UGfJnhtUj
	c/3w==
X-Received: by 10.112.24.108 with SMTP id t12mr6319924lbf.79.1413304186877;
	Tue, 14 Oct 2014 09:29:46 -0700 (PDT)
Received: from opensuse.site (ppp91-76-139-38.pppoe.mtu-net.ru. [91.76.139.38])
	by mx.google.com with ESMTPSA id k7sm5768897lak.22.2014.10.14.09.29.45
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 14 Oct 2014 09:29:46 -0700 (PDT)
Date: Tue, 14 Oct 2014 20:29:42 +0400
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The Gluglug <info@gluglug.org.uk>
Subject: Re: build issue with 631a820: missing initialiser
	[-Werror=missing-field-initializers]
Message-ID: <20141014202942.6f4bd696@opensuse.site>
In-Reply-To: <543D351C.8040009@gluglug.org.uk>
References: <543D351C.8040009@gluglug.org.uk>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.23; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Oct 2014 16:30:03 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQrQkiBUdWUs
IDE0IE9jdCAyMDE0IDE1OjM3OjE2ICswMTAwDQpUaGUgR2x1Z2x1ZyA8aW5mb0BnbHVnbHVnLm9y
Zy51az4g0L/QuNGI0LXRgjoNCg0KPiAtLS0tLUJFR0lOIFBHUCBTSUdORUQgTUVTU0FHRS0tLS0t
DQo+IEhhc2g6IFNIQTENCj4gDQo+ID4gSG1tIC4uLiBpdCBidWlsZHMgZmluZSBoZXJlLCB3aXRo
IGdjYyA0LjguIFdoYXQgY29tcGlsZXIgYW5kDQo+ID4gdmVyc2lvbj8NCj4gDQo+IEdDQyA0LjYu
Mw0KPiANCj4gRGlzdHJvOiBUcmlzcXVlbCA2IChiYXNlZCBvbiBVYnVudHUgMTIuMDQpLg0KPiAN
Cj4gU28gSSBzaG91bGQgdXBncmFkZSBHQ0M/DQoNCg0KVGhhdCBwcm9iYWJseSBtYWtlcyBzZW5z
ZSBhbnl3YXkgYnV0IGZvciB0aGlzIHNwZWNpZmljIHByb2JsZW0gSSBwdXNoZWQNCmEgZml4LiBQ
bGVhc2UgdXBkYXRlIGZyb20gR0lUIGFuZCByZXRlc3QuDQotLS0tLUJFR0lOIFBHUCBTSUdOQVRV
UkUtLS0tLQ0KVmVyc2lvbjogR251UEcgdjIuMC4yMiAoR05VL0xpbnV4KQ0KDQppRVlFQVJFQ0FB
WUZBbFE5VDNZQUNna1FSNkxNdXRwZDk0ekJiQUNnaXRaTERJN1hxZ3BvK1NkK2JlRzc5UDZVDQp4
aVFBbmlEWXZ4Wk5QQ2NHeUl2ZE1PMFdQTGpvdlczRQ0KPThmaXgNCi0tLS0tRU5EIFBHUCBTSUdO
QVRVUkUtLS0tLQ0K

