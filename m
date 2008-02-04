Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM3jT-00048F-UT
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 10:59:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM3jR-00047h-Ku
	for grub-devel@gnu.org; Mon, 04 Feb 2008 10:59:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM3jP-00047P-In
	for grub-devel@gnu.org; Mon, 04 Feb 2008 10:59:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM3jP-00047M-Db
	for grub-devel@gnu.org; Mon, 04 Feb 2008 10:59:39 -0500
Received: from wr-out-0506.google.com ([64.233.184.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JM3jP-0006pZ-Gw
	for grub-devel@gnu.org; Mon, 04 Feb 2008 10:59:39 -0500
Received: by wr-out-0506.google.com with SMTP id 58so1529465wri.10
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 07:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=JyDKBoBc/7zR9tfj87OAh5Edzbhyp6ihGHf1HDnn784=;
	b=Ri8UhusvmfsgsgH9RJEMAH1dxETivZIEn2rURULOR9UoD76CKOv87GOxvU342bJuAz5Ie3zag4U3JDZhM66R9mMbvp1eWZ3TfE5ycIV+ONq+nYrYiO2vTztg/5uPjaMvkvyPHHdDE4w85wNKp1ECB0/sIwIH67svPYKWRh4QVh8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=dWv0bCMjzghipZHfu1VwrdfHnrcLP0vSsU8JjL2sUgaxsQF4WULfQwLnKOWv5xu4Kl1RekgioX70bjuW/TQme+csGcKDOQ4fgPM39ugFlYh1SOfARln8cFWwxL4tGs43YFSkT0eTeGoEy1RDOTeEwZnXHtJo83NwawYYL6XOuNM=
Received: by 10.114.184.7 with SMTP id h7mr708623waf.28.1202140776163;
	Mon, 04 Feb 2008 07:59:36 -0800 (PST)
Received: by 10.114.196.4 with HTTP; Mon, 4 Feb 2008 07:59:36 -0800 (PST)
Message-ID: <b6a2187b0802040759s1c347eb2ycde4f0621bbf182f@mail.gmail.com>
Date: Mon, 4 Feb 2008 23:59:36 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <878x2090ru.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802020515t70f73024g344fab02a9de6ee9@mail.gmail.com>
	<878x2090ru.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] support joliet extension in iso9660 filesystem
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
X-List-Received-Date: Mon, 04 Feb 2008 15:59:41 -0000

On Feb 4, 2008 11:52 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> Hi,
>
> > This patch add joliet extension support for iso9660.
>
> Great!  Hopefully Rockridge still works?

How do this test this? Grub1's stage2_eltorito boot up fine. But I
tried "cat cdboot.img core.img >grub2cd.bin" and doesn't seem to read
from the cd. I got as far as the grub command line after bootup, and
can't locate the linux boot file on the cd.

Any idea on how to read from the cd? I've tried "ls", but can't read
from (ata)/.

Thanks,
Jeff.


