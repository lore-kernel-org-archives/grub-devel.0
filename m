Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HHTHj-00048C-So
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2007 18:11:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HHTHi-000477-Ah
	for grub-devel@gnu.org; Wed, 14 Feb 2007 18:11:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HHTHg-00044B-Fm
	for grub-devel@gnu.org; Wed, 14 Feb 2007 18:11:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HHTHg-00043z-8l
	for grub-devel@gnu.org; Wed, 14 Feb 2007 18:11:32 -0500
Received: from nz-out-0506.google.com ([64.233.162.232])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HHTHg-0004gu-1M
	for grub-devel@gnu.org; Wed, 14 Feb 2007 18:11:32 -0500
Received: by nz-out-0506.google.com with SMTP id s1so330460nze
	for <grub-devel@gnu.org>; Wed, 14 Feb 2007 15:11:31 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=pkYUPhOqPSIXHYvVo7jKiEmTlRT0fNQG8dP+7swmF6jl05yVuks51fWh/y3bkw9byXVGtlm/5DDonjoznd44W2SxR0peRr63YxiPNbyBooRd+wy49RZ+8NDIQYh4nkIdJxFUjxujoSwBgJZ+MI/Ea4n0TJcTDETh+p/OUtOxchc=
Received: by 10.65.114.4 with SMTP id r4mr1687728qbm.1171494690993;
	Wed, 14 Feb 2007 15:11:30 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Wed, 14 Feb 2007 15:11:30 -0800 (PST)
Message-ID: <9f50a7a00702141511w51ef76b9q742f6e6604ad2355@mail.gmail.com>
Date: Wed, 14 Feb 2007 17:11:30 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200702142104.40157.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00702112342n1fcac32dxe159527f6f0fcc43@mail.gmail.com>
	<200702142104.40157.okuji@enbug.org>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] Fix probing for root on i386-pc where grub files are on
	same file system as root filesystem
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
X-List-Received-Date: Wed, 14 Feb 2007 23:11:34 -0000

Interesting. I will try this again. I was working with I believe
fedora core 6. I noticed this was happening. It is not a symlink on
fedora core 6. This may have something to do with udev.

On 2/14/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Monday 12 February 2007 08:42, Jerone Young wrote:
> > This patch fixes the situation with i386-pc where grub-probe &
> > grube-setup are searching for the root fs for grub files  and they
> > happen to be on the same file system as the root ("/") filesystem. If
> > this is the case if when probing /dev , if the partition is a sd* it
> > will not find it because it will find /dev/root first (this is a
> > mistake).
>
> I don't understand. In my system, /dev/root is a symlink, and find_root_device
> skips symlinks. Why does any problem happen?
>
> Thanks,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


