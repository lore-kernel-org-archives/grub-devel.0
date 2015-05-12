Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YsBku-0006ze-UK
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 11:06:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43347)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsBks-0006xu-7S
	for grub-devel@gnu.org; Tue, 12 May 2015 11:05:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsBkm-0004Bd-3X
	for grub-devel@gnu.org; Tue, 12 May 2015 11:05:58 -0400
Received: from mail-oi0-x22b.google.com ([2607:f8b0:4003:c06::22b]:33797)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsBkl-0004BS-Hp
	for grub-devel@gnu.org; Tue, 12 May 2015 11:05:51 -0400
Received: by oiko83 with SMTP id o83so8240259oik.1
	for <grub-devel@gnu.org>; Tue, 12 May 2015 08:05:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=UVrLxmBpVSpQSpYNhg8udofhzq7Zrw1RlpbTbK8pGrQ=;
	b=ax08MIXiWRioKSnO0P53M2BrSbIh5zWQykB/LrSbrgGXNFqFspEnvAg7ZlawpU4IjF
	fO4uKeEl4ExgWL3jf8WVCug1Vy6Xfvbna9ayOA68a4iQxgkFwnlWqQM2rxpEK4sdmg4m
	hFm44TW5q6gd15qV+nHGgzII8B/RJozokh7ft4YgfiFOXQhtfb6iBeDZoxIsMyY9pRIe
	NGRg35eL81juWm84J5grIHHtukFItxutFss5xaaDZeRM3H+Yl7ol7xYAq5GLUV1m1PlP
	Za/w60hs5r3QIab0fBACIggKIHY+Qcxr/gUr1HXvMwZGJZSR85EsGqO0EWuMgC+DqibC
	bt4w==
X-Received: by 10.202.194.214 with SMTP id s205mr11816526oif.39.1431443150557; 
	Tue, 12 May 2015 08:05:50 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com (charybdis-ext.suse.de.
	[195.135.221.2]) by mx.google.com with ESMTPSA id
	l140sm11064771oig.20.2015.05.12.08.05.49 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 12 May 2015 08:05:50 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 12 May 2015 22:57:06 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] grub-install: allow none or multiple install devices on PC
	BIOS
Message-ID: <20150512145706.GC9404@linux-dsax.tai.apac.novell.com>
References: <1431111221-32399-1-git-send-email-arvidjaar@gmail.com>
	<20150512105222.GA7529@linux-dsax.tai.apac.novell.com>
	<20150512145700.195e76a7@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150512145700.195e76a7@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22b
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
X-List-Received-Date: Tue, 12 May 2015 15:05:59 -0000

On Tue, May 12, 2015 at 02:57:00PM +0300, Andrei Borzenkov wrote:
> В Tue, 12 May 2015 18:52:22 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > On Fri, May 08, 2015 at 09:53:41PM +0300, Andrei Borzenkov wrote:
> > > There are two main applications.
> > > 
> 
> It will abort, unfortunately. Changing it is really intrusive as it
> may happen deep in call chain which simply does grub_util_error(). It
> is something that may be considered for the future. BTW as far as I can
> tell pbl aborts installation if any of grub-install invocation failed.
> 

Yes. That's why I would like to confirm the default behavior. It may
be able to proceed regardless of error, but aborting looks better
decision to me.

Thanks,
Michael

