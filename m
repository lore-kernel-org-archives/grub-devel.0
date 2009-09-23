Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqHAf-0007O3-36
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 22:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqHAc-0007N2-48
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:01:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqHAW-0007LA-QJ
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:01:25 -0400
Received: from [199.232.76.173] (port=56859 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqHAW-0007L7-Jp
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:01:20 -0400
Received: from web112116.mail.gq1.yahoo.com ([67.195.22.94]:24757)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <mr_hyro@yahoo.com>) id 1MqHAV-0007yn-Ru
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:01:20 -0400
Received: (qmail 2366 invoked by uid 60001); 23 Sep 2009 02:01:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1253671278; bh=hKVlHMIMwmcD98QdHv/B8R0TQxXqJgIg0qUSCNUj4KQ=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=Joerufv32zZj+QwYLZOlQXTV6zbSOpfpEVLzw/TJ0zO49hwVI46so77ubTsJjv6MjJml9/YI4wbanumg7uoz/6iMH0b2xcXt2qmeHf1K5emyCqcgG15iJdCu6i1DnSS3RSm+uAnnYy3Ebf8gJICsGpbBTTICIf9PItgQMSEX0Xc=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=2eBCeVrMKIGWYfLYjEOz+6flEj0NFqgRpltBd32kX/HuvFUPh16u9+iEod7N8kvPvxzl0bXlh7qJZMcew+VLW7T8nxWJC0nAmXs1lQAY07sqhDV08vDqm2c0AF4U9ELgC/D/If3atf9wzV0KhHdR5JMEEKOxDKDROHZGLX5pMeo=;
Message-ID: <875790.2323.qm@web112116.mail.gq1.yahoo.com>
X-YMail-OSG: uwUK8Z8VM1mW2BbU3nFPLkGYM3FpHL9pp.xMw7p6IoP2LWvjGEEwNyuWDJ6tQXRWVZqpG2QA2cr70l0rphuskaF_9Bu16UbZbN62TytSEDtIbdrSOyhyb58jNySHMt3JnT8X0m7Yw7ty5pB4CP30StQZRuBlzhIs3xbKJe4nvvEPMK_ZkBZ00chQGur3jZnQdgLSs9NEdAIxSfOu5hDT65PfvH7vxbyI.F1zq_LFX1SXARF47vn2XxUGkssUfHJfhdrCkhdF09EJfKuYhOm2aE5VWhwqbH3hQSZtoOz23O3O.Ab96vxom5izChYEoiYvpOJsWiz6JiS6gbH2nkoNHug_zsprzg--
Received: from [98.109.157.67] by web112116.mail.gq1.yahoo.com via HTTP;
	Tue, 22 Sep 2009 19:01:18 PDT
X-Mailer: YahooMailClassic/7.0.14 YahooMailWebService/0.7.347.2
Date: Tue, 22 Sep 2009 19:01:18 -0700 (PDT)
From: Andrey Shuvikov <mr_hyro@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0-314543374-1253671278=:2323"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: grub-install for FreeBSD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Sep 2009 02:01:26 -0000

--0-314543374-1253671278=:2323
Content-Type: text/plain; charset=us-ascii

Hello,

I tried to install Grub2 under FreeBSD but grub-install failed because readlink doesn't understand -f and stat doesn't have -c. I edited grub-mkconfig_lib.in to use different commands instead. I'm not sure it's the right way to handle this difference but it worked. The patch is attached.

Regards,
Andrey


      
--0-314543374-1253671278=:2323
Content-Type: application/octet-stream; name="freebsd.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="freebsd.patch"

SW5kZXg6IHV0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KPT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PQotLS0gdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgkocmV2
aXNpb24gMjYwNykKKysrIHV0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4JKHdv
cmtpbmcgY29weSkKQEAgLTI1LDYgKzI1LDE3IEBACiAKIGdydWJfcHJvYmU9
JHtzYmluZGlyfS9gZWNobyBncnViLXByb2JlIHwgc2VkICR7dHJhbnNmb3Jt
fWAKIAorY2FzZSAiYHVuYW1lIDI+L2Rldi9udWxsYCIgaW4KKyAgRnJlZUJT
RCopCisgICAgZ3J1Yl9yZWFkbGluaz1yZWFscGF0aAorICAgIGdydWJfZ2V0
ZGV2aWNlPSJzdGF0IC1mICVkIgorICAgIDs7CisgICopCisgICAgZ3J1Yl9y
ZWFkbGluaz0icmVhZGxpbmsgLWYiCisgICAgZ3J1Yl9nZXRkZXZpY2U9InN0
YXQgLWMgJWQiCisgICAgOzsKK2VzYWMKKwogZ3J1Yl93YXJuICgpCiB7CiAg
IGVjaG8gIldhcm5pbmc6ICRAIiA+JjIKQEAgLTM5LDcgKzUwLDcgQEAKICAg
ZmkKIAogICAjIGNhbm9uaWNhbGl6ZQotICBpZiBwYXRoPWByZWFkbGluayAt
ZiAkcGF0aGAgOyB0aGVuIDogOyBlbHNlCisgIGlmIHBhdGg9YCRncnViX3Jl
YWRsaW5rICRwYXRoYCA7IHRoZW4gOiA7IGVsc2UKICAgICByZXR1cm4gMQog
ICBmaQogCkBAIC01MCwxMiArNjEsMTIgQEAKICAgICBkaXI9YGVjaG8gJHBh
dGggfCBzZWQgLWUgInMsL1teL10qJCwsZyJgCiAgIGZpCiAKLSAgbnVtPWBz
dGF0IC1jICVkICRkaXJgCisgIG51bT1gJGdydWJfZ2V0ZGV2aWNlICRkaXJg
CiAKICAgIyB0aGlzIGxvb3Agc2V0cyAkZGlyIHRvIHRoZSByb290IGRpcmVj
dG9yeSBvZiB0aGUgZmlsZXN5c3RlbSB3ZSdyZSBpbnNwZWN0aW5nCiAgIHdo
aWxlIDogOyBkbwotICAgIHBhcmVudD1gcmVhZGxpbmsgLWYgJGRpci8uLmAK
LSAgICBpZiBbICJ4YHN0YXQgLWMgJWQgJHBhcmVudGAiID0gIngkbnVtIiBd
IDsgdGhlbiA6IDsgZWxzZQorICAgIHBhcmVudD1gJGdydWJfcmVhZGxpbmsg
JGRpci8uLmAKKyAgICBpZiBbICJ4YCRncnViX2dldGRldmljZSAkcGFyZW50
YCIgPSAieCRudW0iIF0gOyB0aGVuIDogOyBlbHNlCiAgICAgICAjICRwYXJl
bnQgaXMgYW5vdGhlciBmaWxlc3lzdGVtOyB3ZSBmb3VuZCBpdC4KICAgICAg
IGJyZWFrCiAgICAgZmkK

--0-314543374-1253671278=:2323--


