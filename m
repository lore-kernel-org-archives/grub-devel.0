Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNpdQ-00072m-EK
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2013 15:15:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44689)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UNpdJ-00071I-5O
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:15:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UNpdC-0007DK-RB
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:15:37 -0400
Received: from mail-lb0-f180.google.com ([209.85.217.180]:39992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UNpdC-0007Cu-Kd
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:15:30 -0400
Received: by mail-lb0-f180.google.com with SMTP id t11so3078316lbi.11
	for <grub-devel@gnu.org>; Thu, 04 Apr 2013 12:15:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:in-reply-to
	:references:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=EVWGjrkI2F0hxjLLmeHCYNN4Qv+yYy7xJgx+tfrDDHY=;
	b=HEFHh27PCbqrjfvymcGZCNlf/mHlBs2hhVcJSJNvyywNGOVSF2JEkk4lyMp/oBcjKO
	QgTh8A2MQJ0aMrcHSuqRK+YwbGFg9VqHKwBwe7cE15KTVQhfDW4SCtT6HOYIwHosRv1W
	6tcGmYIc9aujTS3846B+aDfQgNlGOPZ6HOjzYQf2c31q1Q8CwHp466SbY0AZRTF7d7wo
	XdtNHqJPhakoilRJBT9Fo/GqzmxuB+i5byUPSOYaYbeveGkLVxIt+ugAWgXWQlSM3aNa
	1WAd65wY+hmSFU8L8+oMFMFq4Hzpc63BsAKSY/PGCl3Z/LsEu9UP7BKqCSKAydm844/O
	Wktg==
X-Received: by 10.112.98.227 with SMTP id el3mr4240645lbb.131.1365102929059;
	Thu, 04 Apr 2013 12:15:29 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id m9sm2867945lbm.3.2013.04.04.12.15.27
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 04 Apr 2013 12:15:28 -0700 (PDT)
Date: Thu, 4 Apr 2013 23:15:26 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 5/7] add imported "FDT" module for flattened device tree
	operations
Message-ID: <20130404231526.65f76aab@opensuse.site>
In-Reply-To: <515DCE35.7070501@ubuntu.com>
References: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
	<515B41F9.1080409@ubuntu.com> <515DC4CB.8030606@gmail.com>
	<515DCE35.7070501@ubuntu.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.180
Cc: psusi@ubuntu.com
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
X-List-Received-Date: Thu, 04 Apr 2013 19:15:42 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQr3IFRodSwg
MDQgQXByIDIwMTMgMTU6MDI6MTMgLTA0MDANClBoaWxsaXAgU3VzaSA8cHN1c2lAdWJ1bnR1LmNv
bT4g0MnbxdQ6DQoNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBBbHNvIHlvdQ0KPiBhcHBlYXIgdG8gYmUgdXNpbmcgdGhlIG5vdyBw
b3B1bGFyIGFuZCB2aWxlIHJlcGx5LXRvLWxpc3QgZnVuY3Rpb24gdG8NCj4gc2VuZCByZXBsaWVz
IG9ubHkgdG8gdGhlIG1haWxpbmcgbGlzdC4NCg0KQWN0dWFsbHkgbGlzdCBzZXRzIFJlcGx5LVRv
LCBzbyBpdCBpcyBub3QgbmVjZXNzYXJ5IHJlcGx5LXRvLWxpc3QuDQoNCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgc28gcGxlYXNlIHVzZSByZXBseS10by1hbGwgaW5zdGVhZC4NCj4gDQoNCkFu
ZCBJIHdhcyBzbyBvZnRlbiBjaGFzdGlzZWQgZXhhY3RseSBmb3IgdXNpbmcgcmVwbHktdG8tYWxs
Lg0KDQpTbyB3aGF0IGRvIHlvdSBzdWdnZXN0IHdoZW4gb25lIHN1YnNjcmliZXIgcmVxdWVzdHMg
cmVwbHktdG8tbGlzdCBhbmQNCmFub3RoZXIgLSByZXBseS10by1hbGw/DQotLS0tLUJFR0lOIFBH
UCBTSUdOQVRVUkUtLS0tLQ0KVmVyc2lvbjogR251UEcgdjIuMC4xOSAoR05VL0xpbnV4KQ0KDQpp
RVlFQVJFQ0FBWUZBbEZkMFU0QUNna1FSNkxNdXRwZDk0enNyQUNmWU4zMUYwYmRXYmxaOEs5S1Nq
b0NFb3F6DQptb2dBbmpsOTFXMlo0N3Q3aW9oMDcxNnVZbWw0ejh1SQ0KPXJ6V0kNCi0tLS0tRU5E
IFBHUCBTSUdOQVRVUkUtLS0tLQ0K

