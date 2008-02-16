Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQRms-0007KK-Sm
	for mharc-grub-devel@gnu.org; Sat, 16 Feb 2008 13:29:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQRmq-0007K0-Ja
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:29:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQRmp-0007IK-Oa
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:29:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQRmp-0007IE-Jb
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:29:19 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JQRmp-0003bp-Av
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:29:19 -0500
Received: by ti-out-0910.google.com with SMTP id a20so711575tia.10
	for <grub-devel@gnu.org>; Sat, 16 Feb 2008 10:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SEbn9eReJZTIQPXBg6RfopyloF4HcRpYofaqfaRmAMg=;
	b=HUM3nj4V7/tVOQb+ayzLeZ7sW0NFh+pc0JG79BFBrp28n9+HNlVIu3vZiNkbS3/3hoVxgHudGgCK53o6CdPF8QZkEi3oIVhOI2/n3f9BmRqslJMZBt0lrED46FRO55ecDh+dmVUG/x6dH/JVfbETvozQWMKZ21iOzJq9OZGeXd0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=l0Z1X3tpV/6THdgmWipp+kOQQsOWOrx9aZce/icc4K8wb+Hd4Nbw2o3IKMp5IcIBqhs/m8m1IZNB4A5+lajQfdxBTuqURCU+nWwIYP08XnYQvYBVO/zcsxhjIC0CGEZSNZ1Y/9i8NWWRzOvTXosB65a06qZ+ReXvllp9VfKqc/U=
Received: by 10.110.3.15 with SMTP id 15mr2841987tic.51.1203186556585;
	Sat, 16 Feb 2008 10:29:16 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sat, 16 Feb 2008 10:29:16 -0800 (PST)
Message-ID: <ca0f59980802161029j484e7c5erd60640e4c2fc05ad@mail.gmail.com>
Date: Sun, 17 Feb 2008 02:29:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1203185563.5135.5.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
	<fp442l$dpl$1@ger.gmane.org>
	<ca0f59980802150614k5b1e1295s29c9a4648db73ed8@mail.gmail.com>
	<fp4mft$nog$1@ger.gmane.org>
	<ca0f59980802160843w57dd776bybd4bbec1d0479913@mail.gmail.com>
	<1203185563.5135.5.camel@k9.localnet>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Sat, 16 Feb 2008 18:29:21 -0000

On Feb 17, 2008 2:12 AM, walt <wa1ter@myrealbox.com> wrote:
>
> On Sun, 2008-02-17 at 00:43 +0800, Bean wrote:
> > ...
> > Anyway, i think the bsd module should be fine, here is the whole
> > patch, if nobody objects, i would like to commit it soon...
>
> I vote yes, thanks.  I can boot freebsd directly, openbsd directly,
> netbsd directly or using multiboot.  The only problem is that 'aout'
> doesn't appear as one of the commands I can choose, so I couldn't
> try it.  When I used grub-mkimage I included aout.mod -- should that
> be needed in addition to bsd.mod?
>
> Great work, Bean, thanks.

aout is shared code for a.out support, bsd module use it to load the
a.out format kernel (/boot/loader in freebsd). you don't need to
specify it directly, grub-mkimage can figure out bsd depend on aout
and load it automatically.

-- 
Bean


