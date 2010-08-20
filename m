Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OmPqX-0003PF-Bk
	for mharc-grub-devel@gnu.org; Fri, 20 Aug 2010 07:33:17 -0400
Received: from [140.186.70.92] (port=38453 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OmPqT-0003NR-KI
	for grub-devel@gnu.org; Fri, 20 Aug 2010 07:33:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OmPqS-0000mH-9C
	for grub-devel@gnu.org; Fri, 20 Aug 2010 07:33:13 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:37918)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OmPqS-0000mB-6J
	for grub-devel@gnu.org; Fri, 20 Aug 2010 07:33:12 -0400
Received: by iwn33 with SMTP id 33so1050115iwn.0
	for <grub-devel@gnu.org>; Fri, 20 Aug 2010 04:33:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	bh=hi3k0IZ00msY4/V1aXtdKkUMBo9/u0g+YhCp/8M0v6A=;
	b=W+/KiaanR/8NLD0/QzBso7MB9tdfnzhM10qOnNgfJTYEDy6+lTE2VfnsMiEs/lUMw8
	KewJQ46xTPRYaOHI0Ov68+Ft+J1YUZvXsNmAACwaLE/vS8VBkunaP5n1ZsAjNFgmIgWl
	yIjTx3C11Y6KtwImFVsGg8BMlPibCKAvqLIX8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=deUXtlevMYfBE+ArWpaqV93hi7Na+BmEIp/9oXN0M7sLaXZp5QBWj4oWfPEtBmyWyt
	d56BNid0df5QDrCaGS9uJ59nnYJqG/KCIFcMIi5uEkB72Uvk/B8OV5aL0+vsJPM3Y/2K
	7x4Q4YmXp5AiwfwN6bHQnOhg97mL9vwqzgWIc=
MIME-Version: 1.0
Received: by 10.231.59.212 with SMTP id m20mr1480144ibh.130.1282303990435;
	Fri, 20 Aug 2010 04:33:10 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.158.146 with HTTP; Fri, 20 Aug 2010 04:33:10 -0700 (PDT)
In-Reply-To: <20100818141602.GC12396@riva.ucam.org>
References: <20100818130757.88123.80791.reportbug@kfreebsd-amd64.aurel32.net>
	<20100818141602.GC12396@riva.ucam.org>
Date: Fri, 20 Aug 2010 13:33:10 +0200
X-Google-Sender-Auth: SgeHb4HipaHMjLIu2nSIXYWsT3U
Message-ID: <AANLkTinaZawKC44Z_+EnbrSk2B6kaxh223rOgwdxUK4=@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485e812d8d82527048e3fa9dc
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
X-List-Received-Date: Fri, 20 Aug 2010 11:33:15 -0000

--001485e812d8d82527048e3fa9dc
Content-Type: text/plain; charset=UTF-8

2010/8/18, Colin Watson <cjwatson@ubuntu.com>:
> On Wed, Aug 18, 2010 at 03:07:57PM +0200, Aurelien Jarno wrote:
>> Since GNU/kFreeBSD switch to grub as the default bootloader, it is
>> almost possible to use an ext2 or xfs root filesystem. While there
>> is not a lot of interest in doing that, the patch to do it is quite
>> small. Could you please apply it in the next upload?
>
> Sending upstream first.  Does this require copyright assignment?

I'd rather make it generic, something like this.  Does it work for you?

This has interesting side-effects, like for example it would be possible to
build UFS as a module.

-- 
Robert Millan

--001485e812d8d82527048e3fa9dc
Content-Type: text/x-patch; charset=US-ASCII; name="fs.diff"
Content-Disposition: attachment; filename="fs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

MjAxMC0wOC0yMCAgUm9iZXJ0IE1pbGxhbiAgPHJtaEBnbnUub3JnPgoKCSogdXRpbC9ncnViLmQv
MTBfa2ZyZWVic2QuaW4gKGtmcmVlYnNkX2VudHJ5KTogQWRkIGdlbmVyaWMgbW9kdWxlCglsb2Fk
IHJvdXRpbmUuCglNYXAgR1JVQiBgZXh0MicgdG8ga0ZyZWVCU0QgYGV4dDJmcycuCgo9PT0gbW9k
aWZpZWQgZmlsZSAndXRpbC9ncnViLmQvMTBfa2ZyZWVic2QuaW4nCi0tLSB1dGlsL2dydWIuZC8x
MF9rZnJlZWJzZC5pbgkyMDEwLTA4LTA4IDE0OjI3OjU4ICswMDAwCisrKyB1dGlsL2dydWIuZC8x
MF9rZnJlZWJzZC5pbgkyMDEwLTA4LTE5IDIxOjU0OjU5ICswMDAwCkBAIC05Miw2ICs5MiwxNCBA
QCBFT0YKIAlrZnJlZWJzZF9tb2R1bGUJCSR7cmVsX2Rpcm5hbWV9L3pmcy96cG9vbC5jYWNoZSB0
eXBlPS9ib290L3pmcy96cG9vbC5jYWNoZQogRU9GCiAgICAgOzsKKyAgICAqKQorICAgICAgbHMg
IiR7bW9kdWxlX2Rpcn0vJHtrZnJlZWJzZF9mc30ua28iID4gL2Rldi9udWxsCisKKyAgICAgIHBy
aW50ZiAnJXNcbicgIiR7cHJlcGFyZV9tb2R1bGVfZGlyX2NhY2hlfSIKKyAgICAgIGNhdCA8PCBF
T0YKKwlrZnJlZWJzZF9tb2R1bGVfZWxmCSR7bW9kdWxlX2Rpcl9yZWx9LyR7a2ZyZWVic2RfZnN9
LmtvCitFT0YKKyAgICA7OwogICBlc2FjCiAKICAgY2F0IDw8IEVPRgpAQCAtMTIxLDggKzEyOSw5
IEBAIHdoaWxlIFsgIngkbGlzdCIgIT0gIngiIF0gOyBkbwogICBmaQogCiAgIGNhc2UgJHtHUlVC
X0ZTfSBpbgotICAgIHVmczEgfCB1ZnMyKSAgICAgICAga2ZyZWVic2RfZnM9dWZzIDs7Ci0gICAg
KikgICAgICAgICAgICAgICAgICBrZnJlZWJzZF9mcz0ke0dSVUJfRlN9IDs7CisgICAgdWZzMSB8
IHVmczIpCWtmcmVlYnNkX2ZzPXVmcyA7OworICAgIGV4dDIpCQlrZnJlZWJzZF9mcz1leHQyZnMg
OzsKKyAgICAqKQkJCWtmcmVlYnNkX2ZzPSR7R1JVQl9GU30gOzsKICAgZXNhYwogCiAgIGNhc2Ug
JHtHUlVCX0ZTfSBpbgoK
--001485e812d8d82527048e3fa9dc--

