Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QI84l-0002BT-0v
	for mharc-grub-devel@gnu.org; Thu, 05 May 2011 19:35:19 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI84h-00027e-Vj
	for grub-devel@gnu.org; Thu, 05 May 2011 19:35:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI84h-0005Qk-3Q
	for grub-devel@gnu.org; Thu, 05 May 2011 19:35:15 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:64063)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1QI84g-0005QT-SN
	for grub-devel@gnu.org; Thu, 05 May 2011 19:35:15 -0400
Received: by pwi10 with SMTP id 10so1705113pwi.0
	for <grub-devel@gnu.org>; Thu, 05 May 2011 16:35:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type:content-transfer-encoding;
	bh=mDiOTtL8v5SdUku+fMVXb6lKjA6GXRp8wde5O3HwLZA=;
	b=Z/UGSEO3BkZsgj/84K8ka+h7pQFJH3hb0OwYjaKCo6lLPi226VQ0ciUo9DqBzq8jfr
	l77tFS8RXhJ7bZiQGRIIOLBMn+S//hibGqufnWdBqAkfheJKbVCCTpCPfEjJFwX2R8Ug
	qaSuoaMdNSYoH1EoWT5vajlspfNN7zTfBv5Xw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	b=qeXGHRKj5pydpaGDgHkWLFD7m7cu0oxKmeC5rL+S1lbTtV2cgbYoN27SL6dFtvnl2j
	QxlXkCyhtIgPMfn+QGGFkqYJlreTWh3iVPTBd66glMfOLr7muhd19yVE7+yJVwNVLZg3
	YagYlW3nOwfH3SVqmVf0I/5TKm0IDkEk0hq8E=
Received: by 10.68.59.225 with SMTP id c1mr2080164pbr.354.1304638514070; Thu,
	05 May 2011 16:35:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.68.41.98 with HTTP; Thu, 5 May 2011 16:34:54 -0700 (PDT)
In-Reply-To: <4DC32D2A.6020801@gmail.com>
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4DA1F948.4020506@gmail.com>
	<BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
	<BANLkTi=1oCvkjNVP3=o24f0BK_3F=q5K9Q@mail.gmail.com>
	<4DC32D2A.6020801@gmail.com>
From: Feiran Zheng <famcool@gmail.com>
Date: Fri, 6 May 2011 07:34:54 +0800
Message-ID: <BANLkTi=0xZeoJk7-meAc=x8OGGFj-re1UQ@mail.gmail.com>
Subject: Re: [PATCH] MINIX file system version 3 support
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 May 2011 23:35:16 -0000

2011/5/6 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06.05.2011 00:59, Feiran Zheng wrote:
>> Hi Vladimir,
>>
>> What's the status of minix3 fs patch now, please? Anything else I can do=
?
>>
> it's to be applied after 1.99 is released. Does grub compiles and works
> well under minix?
OK, thanks.

As MINIX has emerged experimental ELF support now, I'm in progress of
porting grub.
Haven't tried latest trunk yet, I read from wiki it's easier to port
pkgsrc version, so I'm trying that one.
I have successfully compiled/installed grub from pkgsrc-wip. But
grub-probe crashes, I have to debug this before it can do any real
work.

--=20
Best regards!
Fam Zheng

