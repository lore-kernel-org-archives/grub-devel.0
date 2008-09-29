Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkEAK-00013W-Pu
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 04:31:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkEAI-000133-FK
	for grub-devel@gnu.org; Mon, 29 Sep 2008 04:31:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkEAG-00012c-Uj
	for grub-devel@gnu.org; Mon, 29 Sep 2008 04:31:34 -0400
Received: from [199.232.76.173] (port=51567 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkEAG-00012Z-RK
	for grub-devel@gnu.org; Mon, 29 Sep 2008 04:31:32 -0400
Received: from wa-out-1112.google.com ([209.85.146.180]:11502)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1KkEAG-00019T-DS
	for grub-devel@gnu.org; Mon, 29 Sep 2008 04:31:32 -0400
Received: by wa-out-1112.google.com with SMTP id k40so950125wah.26
	for <grub-devel@gnu.org>; Mon, 29 Sep 2008 01:31:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=FdsMjOhzYKaZd04J9whCkQvq7QcsRuDc4ctdsvEj1B4=;
	b=JsP2tAi6DFYS5387OrXW16WE8pPvb9udt/DZI/sl4CM1E1TNCgTWjnyAz/xtbJW/9a
	FGpl0hfCQsxWez6Pw/iZoMmFoyNcKniIUt2z0hwa30bO5lsiXiqTk92I/sOVrx8C2peH
	NUKSVbIibbvlv3bemifaAnyGOY7Ne+5d9j35Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Pkrpvkqi0b8N/oG7oMIIE0eLdpC+u1lVA6+fgjYfvTq2oelfcPmWhjYw6GezsLkxq0
	WWZOj9yqjUJs3z6SPmcVqTqgS+jLRwbPP4E3rOV7fB5N4A8LhhES1NVHa1juoNI5zFHK
	/s6NWolgGOD0pu20kbq8+qhzNKEnxZCHg6ysY=
Received: by 10.114.108.15 with SMTP id g15mr5284208wac.181.1222677089730;
	Mon, 29 Sep 2008 01:31:29 -0700 (PDT)
Received: by 10.114.66.5 with HTTP; Mon, 29 Sep 2008 01:31:29 -0700 (PDT)
Message-ID: <460f92b70809290131g5f1ffb7rc1bb32589ea971a8@mail.gmail.com>
Date: Mon, 29 Sep 2008 11:31:29 +0300
From: "Urja Rannikko" <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080928200814.GA20816@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080928200814.GA20816@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: strange iso9660 bug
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
X-List-Received-Date: Mon, 29 Sep 2008 08:31:34 -0000

On Sun, Sep 28, 2008 at 11:08 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> Hi,
>
> I was having a look at this iso9660 image:
>
>  http://syllable.info/Syllable-0.6.4-LiveCD-1.1.iso.bz2
>
> and GRUB seems to behave strangely with it.  When its contents are listed by
> Linux, GRUB Legacy or isoinfo, you get a long list (the "real" data), but
> when they're listed by GRUB 2, you get a short list with only 3 files:
>
>  - autorun.inf
>  - some *.ico file
>  - readme.txt
>

One gets those for windows files in linux by doing:
mount -o loop,norock -t iso9660 /tmp/syllable.iso /mnt/loop
(that was my command line, YMMV)

So i think that you need to support rockridge extensions to see the
for linux content.

-- 
urjaman


