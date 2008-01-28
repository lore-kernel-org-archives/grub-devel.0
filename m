Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJQtF-0006OC-2l
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 05:06:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJQtD-0006NS-EN
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:06:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJQtB-0006M6-B5
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:06:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJQtB-0006M0-3Z
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:06:53 -0500
Received: from rv-out-0910.google.com ([209.85.198.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJQtA-000495-DN
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:06:52 -0500
Received: by rv-out-0910.google.com with SMTP id c27so2504210rvf.6
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 02:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Js3bdvsDaiiUgZp902HeWg6Jp781wPhIQNEBIvPNY9s=;
	b=m5mHgfi/MWQ6wqqkx1r4GbK2Pbsp8sGljnpFLyOb+kllM3RZOceslzgOdTpX33bY/XrcymF5H04Tio1TQuqpEIMp/VwxPOwjC8y9+6P6TULk/djqckPZi4ohq1DNi2Qd2Gfg4xRve16L8+DicEnXU7PwhWYQkLklHeOAhb+PCkY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=wAeiuulxAzVPU4q6MABmkcuGkIqou02Io6sbQUTYsr4ZXYPM3asGKBEEiujxcjqWNGVJ5XTtDNnaZE/QYc2DzmdMkJlvHTjh6DmwBl/zPjctxuMijbTwphNnQvRXSfup9GOiMw8xA7GEVlzE1ADmDnZG0oHLWmH9JkvxMMoWGo4=
Received: by 10.140.180.13 with SMTP id c13mr3282468rvf.188.1201514811159;
	Mon, 28 Jan 2008 02:06:51 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Mon, 28 Jan 2008 02:06:51 -0800 (PST)
Message-ID: <ca0f59980801280206r2395d173kae2360f8c79d3f4d@mail.gmail.com>
Date: Mon, 28 Jan 2008 18:06:51 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bq76xr7w.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
	<20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet> <20080127085329.GA11381@thorin>
	<87bq76xr7w.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Mon, 28 Jan 2008 10:06:55 -0000

On Jan 28, 2008 4:57 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Robert Millan <rmh@aybabtu.com> writes:
>
> > On Sat, Jan 26, 2008 at 01:24:57PM -0800, walt wrote:
> >>
> >> Yes!  I just discovered that I can multiboot the netbsd kernel off
> >> of a FAT32 fs or even an NTFS fs, but *not* off of a UFS fs :o/
> >>
> >> Apparently "something bad" happens to the kernel in the process of
> >> reading or loading it from the UFS fs.  I can read small text files
> >> from a UFS fs, however, so I'm thinking maybe this has something to
> >> do with the size of the netbsd kernel?
> >
> > I just committed a check in grub-probe that attempts to read and verify files
> > using GRUB filesystems and compares them with output from your system.  E.g.
> > if you do:  grub-probe -t fs /full/path/to/file it will compare and verify it
> > using fs/ufs.c.
> >
> > Bean, IIRC you planned add something similar.  Is this feature useful to you?
>
> It's at least useful to me :-)

grub-probe is nice, but i normally use grub-fstest to debug fs
problem, because it have more options.

-- 
Bean


