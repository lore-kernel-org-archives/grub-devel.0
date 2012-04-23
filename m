Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SML9h-00063z-Ap
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 11:26:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SML9a-00060f-M6
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:26:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SML9U-00080G-6b
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:26:14 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:46659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SML9U-0007zr-0R
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:26:08 -0400
Received: by qafl39 with SMTP id l39so2071322qaf.14
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 08:26:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=dsHAUBbqtMkMRYzEDwvm8BPLGSUOdA4nmcyF/8TwImc=;
	b=iWwAJ8Vq9j9OTV2do7yakqI5KabJOslNDOEq6IcxywsQyukit3nEu6MOGIii6DpcXQ
	UmD+CY6I+bOu0sMM9geLIV+0MKx1iuBAdf5KBefoKiQIEgHEeGckVjDT+y4O29ZOxy/l
	oA7D9BdrEl5aE4aT0njLZLdNm7zNOo3K3/1Zjg5HN87RFRoolkrLRSjgEabASV7JZgu3
	iKzOLRK5jGsDWqoPbBguNOgTGj1UxonVM9H/XqpuJCYi1kLDmyuJSJToiV3uGtEwOaHO
	PbUCD3cC7T1e1wDUmZJBWjqVcAWndApzkit5d5i28g0WvPX9jZ5lYpKrWUani7j1um98
	F9Ag==
MIME-Version: 1.0
Received: by 10.229.135.79 with SMTP id m15mr876809qct.63.1335194766208; Mon,
	23 Apr 2012 08:26:06 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 08:26:06 -0700 (PDT)
In-Reply-To: <4F956F96.6030502@gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
Date: Mon, 23 Apr 2012 23:26:06 +0800
Message-ID: <CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Mon, 23 Apr 2012 15:26:20 -0000

Hi,

2012/4/23 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 23.04.2012 16:41, Bean wrote:
>> Hi all,
>>
>> This patch fix three issues:
>>
>> 1, In ntfsdoc, it says namespace =3D 0 means POSIX and it's case
>> sensitive. However, i found out this is not sure in Windows 7 as some
>> system directory use this value as well. Now i ignore this flag and
>> treat all files in ntfs as case insensitive.
> This would be wrong. It's cert=D0=B0inly possible to create files differi=
ng
> only in case in POSIX namespace, so it's case-sensitive. If some system
> directory uses this namespace it's case-sensitive

Do you know any tool that can create case sensitive file in ntfs ?
ntfsdoc is not official so it can get it wrong, or MS may change the
meaning of some flags. At least I can't create file in different case
as those directories so this should mean it's case insensitive.

>> 2, Previous version doesn't return blocklist information for small
>> files embed in MFT, this patch fixes it. For example, create a
>> 512-byte file test in ntfs and try this command:
>>
>> grub-fstest /ntfs.img blocklist /test
> It looks like this part of patch has issues. Like that it doesn't handle
> the case when the read is split across 2 sectors or if MFT entry is at
> offset >=3D1024. Or that it adds some checks (like "invalid mft offset")
> which weren't there previously and which would make GRUB bail out on
> weird FS even if user doesn't want blocklists.

MFT in ntfs is only 1024 bytes, and it must be sector aligned, so if
this test fails, there is serious problem with the fs (or the driver).

> AFAIR MFT is duplicated and so we can't just overwrite it, also MFT can
> more easily change place. In such cases we intentionally skip the
> blocklists (like we do for ZFS and BtrFS). In any case I feel like this
> part shouldn't go it until after 2.00 as it doesn't fix any end-user
> problem (blocklists for embed files would be rejected by any of
> blocklist users, other than blocklist command) and it may cause new
> problems.
no problem.

--=20
Best wishes
Bean

