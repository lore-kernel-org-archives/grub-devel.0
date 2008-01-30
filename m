Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKCGd-0003qz-9D
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 07:42:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKCGb-0003qr-IE
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:42:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKCGa-0003qT-1A
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:42:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKCGZ-0003qQ-QI
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:42:11 -0500
Received: from hs-out-0708.google.com ([64.233.178.244]
	helo=hs-out-2122.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JKCGZ-0001Nv-Jy
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:42:11 -0500
Received: by hs-out-2122.google.com with SMTP id 55so217277hsc.10
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 04:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=YNiHDt+nqR8Omd0vsVJTq0p6lDUmUg2Y/Gq1RMIYhmU=;
	b=VF3dCDYDeZwr68feQybx/nJWXJcaONcK0iqtIDqKMCwOx+axSq6mtBlnz+NZdh0wBZqz+9e13hy9d3AXacYsDqjjI3B4SNF78UXHQ+7lXJ5Gy50JQnqWATAtG1br+HFwlFUQGcxMZjYlfGKOz7DuwvjYbhh4d4e2aMvU4VM224o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TFl09jrai3v7AyH1fVxeDRg+KQXW8NlKgPZLGWBMLdHi7ej1edGAKkPeObJftykSrs0Ox2Tu/TOSVcXPoE1aW6Sgey4leOUNlNfQV1/PcOGJ2sypY019S7IN3lu9Y9TwYeNWhanvtWLiAT9YKUKeQ0ggijR5rrz5xFWglCGDShw=
Received: by 10.110.2.2 with SMTP id 2mr23521tib.14.1201696928772;
	Wed, 30 Jan 2008 04:42:08 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Wed, 30 Jan 2008 04:42:07 -0800 (PST)
Message-ID: <ca0f59980801300442r363bfabdm56c53a12b1057cab@mail.gmail.com>
Date: Wed, 30 Jan 2008 20:42:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1201695867.5117.6.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
	<ca0f59980801280642x2d08ae7ax26b77711ec8c9cba@mail.gmail.com>
	<fnljhg$hjj$1@ger.gmane.org>
	<ca0f59980801282253l6a6b2e61j96360f2b197d85b1@mail.gmail.com>
	<1201695867.5117.6.camel@k9.localnet>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Wed, 30 Jan 2008 12:42:14 -0000

On Jan 30, 2008 8:24 PM, walt <wa1ter@myrealbox.com> wrote:
> Sorry, I gave you incomplete information.  I can use 'multiboot' to load
> the netbsd from any kind of fs, but it makes no difference:  'boot' then
> causes the machine to reboot instantly.  The same applies to aout:  I
> can aout load from any fs, but then 'boot' make the machine hang.  The
> type of fs makes no difference.
>
> I can still 'chainload +1' or 'linux' successfully.
>
> All of the above applies to the latest grub2 from cvs with your most
> recent ufs and aout patches applied.

in this case, the ufs driver should be ok.

btw, do you remember to apply the multiboot patch ? you can also make
a qemu image for me to test.


-- 
Bean


