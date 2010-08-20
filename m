Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OmSmm-0003RH-Be
	for mharc-grub-devel@gnu.org; Fri, 20 Aug 2010 10:41:36 -0400
Received: from [140.186.70.92] (port=37616 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OmSmg-0003Kw-PC
	for grub-devel@gnu.org; Fri, 20 Aug 2010 10:41:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OmSmS-0004YO-FN
	for grub-devel@gnu.org; Fri, 20 Aug 2010 10:41:20 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:58689)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OmSmS-0004YI-C2
	for grub-devel@gnu.org; Fri, 20 Aug 2010 10:41:16 -0400
Received: by ywo7 with SMTP id 7so1557546ywo.0
	for <grub-devel@gnu.org>; Fri, 20 Aug 2010 07:41:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	bh=+e0l4YeM6/dbqaMUP6sZ64brTlry9PMMdtGZoYFA4fg=;
	b=w7NmZ5XFMP8ear43Feyi97pzuV2/Eu//8w6Aj+/YvxjtvAn55Q0PvDJCKJqXJbAAt7
	qJQJlW764/Yseu6ZfV2V62ziNXCUfJRsfFrC9TqwA1epfrKkQQ5ANYLIYpbyw+Lnx1i/
	isSR5O95xDV5sIJLO7CVp3sbbtVKrvmesEmhc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=niLDCMqDSxLwcI0BgDgLKJ4LE7nAqM33GXuC1TtKIkUB1/Q8UVylISCG28SZKLdJjU
	vCujBaMNEPlHyopsuyZG6+VCJHO4+LT+iVHaPMOobylGaMOWhoH0DoP6y0SS/AYrwFW7
	3pHu3fe6/LbtzmRb9wCL3BKuvNGCAkq/Ay9ZA=
MIME-Version: 1.0
Received: by 10.150.197.2 with SMTP id u2mr2004647ybf.75.1282315274674; Fri,
	20 Aug 2010 07:41:14 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.158.146 with HTTP; Fri, 20 Aug 2010 07:41:14 -0700 (PDT)
In-Reply-To: <AANLkTinaZawKC44Z_+EnbrSk2B6kaxh223rOgwdxUK4=@mail.gmail.com>
References: <20100818130757.88123.80791.reportbug@kfreebsd-amd64.aurel32.net>
	<20100818141602.GC12396@riva.ucam.org>
	<AANLkTinaZawKC44Z_+EnbrSk2B6kaxh223rOgwdxUK4=@mail.gmail.com>
Date: Fri, 20 Aug 2010 16:41:14 +0200
X-Google-Sender-Auth: Es7Xq4Un_3EHizLaTXdyayL64H8
Message-ID: <AANLkTinqCVQX_HJaJHsFJ8sD9_fq7t82g2Ox=P8xkHxT@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd304b66fe3ef048e424aff
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 593467-forwarded@bugs.debian.org, Aurelien Jarno <aurel32@debian.org>
Subject: Re: Bug#593467: grub-pc: add support for root ext2/xfs on
	GNU/kFreeBSD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Aug 2010 14:41:33 -0000

--000e0cd304b66fe3ef048e424aff
Content-Type: text/plain; charset=UTF-8

After discussing it with Vladimir I commited this.  I refactored module load
routine while at it, making code a bit more readable.

I tested it, but only with ZFS.  I also verified that loading ufs.ko when
it has been built into kernel doesn't lead to trouble (duplicate modules
are discarded).  Let me know if there were a problem with other filesystems.

-- 
Robert Millan

--000e0cd304b66fe3ef048e424aff
Content-Type: text/x-patch; charset=US-ASCII; name="fs.diff"
Content-Disposition: attachment; filename="fs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

PT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZycKLS0tIENoYW5nZUxvZwkyMDEwLTA4LTE5IDIz
OjE1OjIzICswMDAwCisrKyBDaGFuZ2VMb2cJMjAxMC0wOC0yMCAxNDozNDo1NiArMDAwMApAQCAt
MSwzICsxLDEzIEBACisyMDEwLTA4LTIwICBSb2JlcnQgTWlsbGFuICA8cm1oQGdudS5vcmc+CisK
KwlNYWtlIGtGcmVlQlNEIGNvZGUgbW9yZSBnZW5lcmljIHRvIHN1cHBvcnQgZXh0MmZzIGFzIHJv
b3QsIHVmcyBhcworCWEgc2VwYXJhdGUgbW9kdWxlIGFuZCBtYXliZSBvdGhlciBpbnRlcmVzdGlu
ZyBjb21iaW5hdGlvbnMuCisKKwkqIHV0aWwvZ3J1Yi5kLzEwX2tmcmVlYnNkLmluIChsb2FkX2tm
cmVlYnNkX21vZHVsZSk6IE5ldyBmdW5jdGlvbi4KKwkoa2ZyZWVic2RfZW50cnkpOiBVc2UgbG9h
ZF9rZnJlZWJzZF9tb2R1bGUoKSB0byBsb2FkIG1vZHVsZXMuCisJKGtmcmVlYnNkX2VudHJ5KTog
QWRkIGdlbmVyaWMgZmlsZXN5c3RlbSBtb2R1bGUgbG9hZCByb3V0aW5lLgorCU1hcCBHUlVCIGBl
eHQyJyB0byBrRnJlZUJTRCBgZXh0MmZzJy4KKwogMjAxMC0wOC0yMCAgQ29saW4gV2F0c29uICA8
Y2p3YXRzb25AdWJ1bnR1LmNvbT4KIAogCSogY29tbWFuZHMvaTM4Ni9wYy9zZW5ka2V5LmMgKGtl
eXN5bV90YWJsZSk6IFJlbmFtZSAibnVtbG9jayIgdG8KCj09PSBtb2RpZmllZCBmaWxlICd1dGls
L2dydWIuZC8xMF9rZnJlZWJzZC5pbicKLS0tIHV0aWwvZ3J1Yi5kLzEwX2tmcmVlYnNkLmluCTIw
MTAtMDgtMDggMTQ6Mjc6NTggKzAwMDAKKysrIHV0aWwvZ3J1Yi5kLzEwX2tmcmVlYnNkLmluCTIw
MTAtMDgtMjAgMTQ6Mjk6NTAgKzAwMDAKQEAgLTM5LDYgKzM5LDMxIEBAIGNhc2UgIiR7R1JVQl9E
SVNUUklCVVRPUn0iIGluCiAgIDs7CiBlc2FjCiAKK2xvYWRfa2ZyZWVic2RfbW9kdWxlICgpCit7
CisgIG1vZD0iJDEiCisgIGFsbG93X2ZhaWw9IiQyIgorCisgIGlmICEgdGVzdCAtZSAiJHttb2R1
bGVfZGlyfS8ke21vZH0ua28iIDsgdGhlbgorICAgIGlmIFsgIiR7YWxsb3dfZmFpbH0iID0gInRy
dWUiIF0gOyB0aGVuCisgICAgICAjIFJldHVybiBzaWxlbnRseQorICAgICAgcmV0dXJuCisgICAg
ZWxzZQorICAgICAgIyBQcmludCBhbiBlcnJvciBhbmQgZmFpbC4KKyAgICAgIGxzICIke21vZHVs
ZV9kaXJ9LyR7bW9kfS5rbyIgPiAvZGV2L251bGwKKyAgICBmaQorICBmaQorCisgIGlmIFsgLXog
IiR7cHJlcGFyZV9tb2R1bGVfZGlyX2NhY2hlfSIgXTsgdGhlbgorICAgIHByZXBhcmVfbW9kdWxl
X2Rpcl9jYWNoZT0iJChwcmVwYXJlX2dydWJfdG9fYWNjZXNzX2RldmljZSAkKGdydWItcHJvYmUg
LXQgZGV2aWNlICIke21vZHVsZV9kaXJ9IikgfCBzZWQgLWUgInMvXi9cdC8iKSIKKyAgZmkKKwor
ICBwcmludGYgJyVzXG4nICIke3ByZXBhcmVfbW9kdWxlX2Rpcl9jYWNoZX0iCisgIGNhdCA8PCBF
T0YKKwlrZnJlZWJzZF9tb2R1bGVfZWxmCSR7bW9kdWxlX2Rpcl9yZWx9LyR7bW9kfS5rbworRU9G
Cit9CisKIGtmcmVlYnNkX2VudHJ5ICgpCiB7CiAgIG9zPSIkMSIKQEAgLTUxLDkgKzc2LDYgQEAg
a2ZyZWVic2RfZW50cnkgKCkKICAgaWYgWyAteiAiJHtwcmVwYXJlX2Jvb3RfY2FjaGV9IiBdOyB0
aGVuCiAgICAgcHJlcGFyZV9ib290X2NhY2hlPSIkKHByZXBhcmVfZ3J1Yl90b19hY2Nlc3NfZGV2
aWNlICR7R1JVQl9ERVZJQ0VfQk9PVH0gfCBzZWQgLWUgInMvXi9cdC8iKSIKICAgZmkKLSAgaWYg
WyAteiAiJHtwcmVwYXJlX21vZHVsZV9kaXJfY2FjaGV9IiBdOyB0aGVuCi0gICAgcHJlcGFyZV9t
b2R1bGVfZGlyX2NhY2hlPSIkKHByZXBhcmVfZ3J1Yl90b19hY2Nlc3NfZGV2aWNlICQoZ3J1Yi1w
cm9iZSAtdCBkZXZpY2UgIiR7bW9kdWxlX2Rpcn0iKSB8IHNlZCAtZSAicy9eL1x0LyIpIgotICBm
aQogCiAgIHByaW50ZiAnJXNcbicgIiR7cHJlcGFyZV9ib290X2NhY2hlfSIKICAgY2F0IDw8IEVP
RgpAQCAtNjcsMjYgKzg5LDEzIEBAIEVPRgogRU9GCiAgIGZpCiAKLSAgaWYgdGVzdCAtZSAiJHtt
b2R1bGVfZGlyfS9hY3BpLmtvIiA7IHRoZW4KLSAgICBwcmludGYgJyVzXG4nICIke3ByZXBhcmVf
bW9kdWxlX2Rpcl9jYWNoZX0iCi0gICAgY2F0IDw8IEVPRgotCWtmcmVlYnNkX21vZHVsZV9lbGYJ
JHttb2R1bGVfZGlyX3JlbH0vYWNwaS5rbwotRU9GCi0gIGZpCisgIGxvYWRfa2ZyZWVic2RfbW9k
dWxlIGFjcGkgdHJ1ZQogCiAgIGNhc2UgIiR7a2ZyZWVic2RfZnN9IiBpbgogICAgIHpmcykKLSAg
ICAgIGZvciBpIGluICIke21vZHVsZV9kaXJ9L29wZW5zb2xhcmlzLmtvIiAiJHttb2R1bGVfZGly
fS96ZnMua28iIFwKLSAgICAgICAgICAiJHtkaXJuYW1lfS96ZnMvenBvb2wuY2FjaGUiIDsgZG8K
LSAgICAgICAgbHMgIiRpIiA+IC9kZXYvbnVsbAotICAgICAgZG9uZQotCi0gICAgICBwcmludGYg
JyVzXG4nICIke3ByZXBhcmVfbW9kdWxlX2Rpcl9jYWNoZX0iCi0gICAgICBjYXQgPDwgRU9GCi0J
a2ZyZWVic2RfbW9kdWxlX2VsZgkke21vZHVsZV9kaXJfcmVsfS9vcGVuc29sYXJpcy5rbwotCWtm
cmVlYnNkX21vZHVsZV9lbGYJJHttb2R1bGVfZGlyX3JlbH0vemZzLmtvCi1FT0YKKyAgICAgIGxv
YWRfa2ZyZWVic2RfbW9kdWxlIG9wZW5zb2xhcmlzIGZhbHNlCiAKKyAgICAgIGxzICIke2Rpcm5h
bWV9L3pmcy96cG9vbC5jYWNoZSIgPiAvZGV2L251bGwKICAgICAgIHByaW50ZiAnJXNcbicgIiR7
cHJlcGFyZV9ib290X2NhY2hlfSIKICAgY2F0IDw8IEVPRgogCWtmcmVlYnNkX21vZHVsZQkJJHty
ZWxfZGlybmFtZX0vemZzL3pwb29sLmNhY2hlIHR5cGU9L2Jvb3QvemZzL3pwb29sLmNhY2hlCkBA
IC05NCw2ICsxMDMsOCBAQCBFT0YKICAgICA7OwogICBlc2FjCiAKKyAgbG9hZF9rZnJlZWJzZF9t
b2R1bGUgJHtrZnJlZWJzZF9mc30gZmFsc2UKKwogICBjYXQgPDwgRU9GCiAJc2V0IGtGcmVlQlNE
LnZmcy5yb290Lm1vdW50ZnJvbT0ke2tmcmVlYnNkX2ZzfToke2tmcmVlYnNkX2RldmljZX0KIAlz
ZXQga0ZyZWVCU0QudmZzLnJvb3QubW91bnRmcm9tLm9wdGlvbnM9cncKQEAgLTEyMSw4ICsxMzIs
OSBAQCB3aGlsZSBbICJ4JGxpc3QiICE9ICJ4IiBdIDsgZG8KICAgZmkKIAogICBjYXNlICR7R1JV
Ql9GU30gaW4KLSAgICB1ZnMxIHwgdWZzMikgICAgICAgIGtmcmVlYnNkX2ZzPXVmcyA7OwotICAg
ICopICAgICAgICAgICAgICAgICAga2ZyZWVic2RfZnM9JHtHUlVCX0ZTfSA7OworICAgIHVmczEg
fCB1ZnMyKQlrZnJlZWJzZF9mcz11ZnMgOzsKKyAgICBleHQyKQkJa2ZyZWVic2RfZnM9ZXh0MmZz
IDs7CisgICAgKikJCQlrZnJlZWJzZF9mcz0ke0dSVUJfRlN9IDs7CiAgIGVzYWMKIAogICBjYXNl
ICR7R1JVQl9GU30gaW4KCg==
--000e0cd304b66fe3ef048e424aff--

