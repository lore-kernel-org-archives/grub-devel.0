Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4gmM-0000WQ-Dg
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 17:48:46 -0400
Received: from [140.186.70.92] (port=56587 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4gmK-0000WL-Iu
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:48:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4gmJ-0007Yz-Bq
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:48:44 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:49921)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4gmJ-0007Yv-8U
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:48:43 -0400
Received: by qyk30 with SMTP id 30so601862qyk.0
	for <grub-devel@gnu.org>; Tue, 29 Mar 2011 14:48:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=4ybaxN/SiAL5wOfj8J4Lx6fCIaPEHdwlcC+EpHxXtbw=;
	b=C2CVxYYW9y8v82TQsK9lMmzHdp1Vm3BR6wGOVbHIzKovLuriMdq49qtcyOO2CH1eTW
	95Hi1jm5ckIjrlKHYltVQD2mfwE0VX9klAukloTW5sg4YrUpyJX5GJ31PWO0n91C3LaG
	LVAjVewyEi8XacMWmN6eP+VQMhYGOChG640/g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	b=RApxDL/JepVKbz7hha+rXaePcg9CW3XtNTW9TvnlVjccMZoUF1sb4M7iPPRrhe9JmW
	Xxhd/wuAynLjDnrrMnLUeq8OVh8USuotqbDo+sJj9P6RwaR7Cqch1SAb/fEJCHQONaTn
	IcrO9bR4G6DLQWdTmlDeV1dKnXj08TiSj0XLU=
MIME-Version: 1.0
Received: by 10.229.51.134 with SMTP id d6mr369877qcg.89.1301435322617; Tue,
	29 Mar 2011 14:48:42 -0700 (PDT)
Received: by 10.229.77.221 with HTTP; Tue, 29 Mar 2011 14:48:42 -0700 (PDT)
In-Reply-To: <581902.96324.qm@web63504.mail.re1.yahoo.com>
References: <581902.96324.qm@web63504.mail.re1.yahoo.com>
Date: Tue, 29 Mar 2011 16:48:42 -0500
Message-ID: <AANLkTikT3M9CeqQo_BPG5s0b2dHmo4ZMzgh5USjRZKBy@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.176
Cc: Gus Zernial <gus_zernial@yahoo.com>
Subject: Re: Out of Memory Error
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
X-List-Received-Date: Tue, 29 Mar 2011 21:48:45 -0000

On Mon, Mar 28, 2011 at 2:56 PM, Gus Zernial <gus_zernial@yahoo.com> wrote:
> I've posted my problem to this list before without getting a
> solution - also to grub-help and Ubuntu forum(s), no answer - I'm
> stumped and would really appreciate help.
>
> I have Kubuntu 10.10, a custom 2.6.37.1 kernel, and GRUB2. I was on
> v1.98 when the problem started, I'm now on 1.99~rc1 which I downloaded
> and compiled, the upgrade didn't help.
>
> My system has three disks - / is on an SSD, and /home is on the other

Which SSD?  This sounds rather like the infamous OCZ time warp.  Are
other changes made to the SSD lost, or only the boot sector?

