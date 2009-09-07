Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkdaB-0005g3-DV
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 08:44:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mkda9-0005fy-4T
	for grub-devel@gnu.org; Mon, 07 Sep 2009 08:44:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mkda3-0005de-Q3
	for grub-devel@gnu.org; Mon, 07 Sep 2009 08:44:28 -0400
Received: from [199.232.76.173] (port=58328 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mkda3-0005dQ-Kq
	for grub-devel@gnu.org; Mon, 07 Sep 2009 08:44:23 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199]:42691)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mkda3-0002gk-AD
	for grub-devel@gnu.org; Mon, 07 Sep 2009 08:44:23 -0400
Received: by pzk37 with SMTP id 37so898036pzk.26
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 05:44:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=oZaN6Gd825KIMSCWpQI4dUCzSvZL+5OHs2+qNPQ2t0E=;
	b=xCbNIW/z/oBKbJPKVIWClnbrNknNJYAllJSbIFgytQxqsetkdIMz79auYuvuGeH/Nt
	EGl0kKclmkJMmL153LKY8HStBcqVfDMcjPG4dKk801IoRtVOdX8+LFy7+bxJkOORLGrN
	K6qYkx/TbNLWiQZ6YmGvFLNFsFGUK7H8m9XjA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=VtNU0lkIcvY/axKdKANVXXb4maUSpI/y9w0IFJjt5Cfo3LHzyqWwc71/oYjQpA7mPJ
	P7VL571L3qCKwMbE/cTp7+GCfPJHh0YW39B/qUnvbEjlIP6i9tCQl8FgLywjSfnZOZ1Q
	XHPEbOSCG/taLLHa9975v65QfIzu/NoAE2/DQ=
MIME-Version: 1.0
Received: by 10.141.5.21 with SMTP id h21mr3335412rvi.260.1252327461964; Mon, 
	07 Sep 2009 05:44:21 -0700 (PDT)
In-Reply-To: <20090907105125.GN13423@riva.ucam.org>
References: <20090907093030.GL13423@riva.ucam.org>
	<ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
	<20090907101850.GM13423@riva.ucam.org>
	<ca0f59980909070339i3f311d5y759c9eb740e58b8c@mail.gmail.com>
	<20090907105125.GN13423@riva.ucam.org>
Date: Mon, 7 Sep 2009 20:44:21 +0800
Message-ID: <ca0f59980909070544i701ec96fvbc4d338f2449ceda@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 12:44:29 -0000

On Mon, Sep 7, 2009 at 6:51 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> On Mon, Sep 07, 2009 at 06:39:13PM +0800, Bean wrote:
>> On Mon, Sep 7, 2009 at 6:18 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
>> > On Mon, Sep 07, 2009 at 06:07:48PM +0800, Bean wrote:
>> >> Actually I've considered this before. My goal is to add a mini FUSE fs
>> >> interface so that it can have read/write support in grub2 !
>> >
>> > I'm actively uninterested in write support; in this case it would do
>> > much more harm than good.
>>
>> Hi,
>>
>> It has some usage, actually both OpenFirmware and EFI have write
>> driver, it can be used to edit boot config files. And we don't need to
>> support all fs, for example, write support for fat is quite useful
>> while don't require much effort to implement.
>
> In the case of os-prober, write support is unnecessary and I do not want
> it enabled. I don't mind what's done elsewhere, but for the use case of
> os-prober it absolutely must be possible to turn off write support.

Hi,

Yep, when operated in os environment, write support need to be
disabled otherwise it could interfere with native driver and corrupt
the fs, but it's relatively safe to enable it in grub for simple fs
like fat.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


