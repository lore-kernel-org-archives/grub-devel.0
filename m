Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCvJP-0002UK-QK
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 07:43:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCvJN-0002Ra-JN
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:43:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCvJN-0002QT-0a
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:43:17 -0400
Received: from [199.232.76.173] (port=35675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCvJM-0002Q2-LU
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:43:16 -0400
Received: from po-out-1718.google.com ([72.14.252.155]:16561)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KCvJM-0007gK-6z
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:43:16 -0400
Received: by po-out-1718.google.com with SMTP id c31so2829406poi.1
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 04:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dmv1ha1qzOZFPoEwCU+eq1xEfYPMP99OgwdrOcxYrPk=;
	b=j3uayUdpB/SHF5cTY+tNguw3/cReSuoVDq6Yu9t7HJgvbgZWxCTTBK6ySGMM68DQEe
	knHSXwtCy5WTtQtkpeIpKxEJyOJAdUzhCvUgum0lzK0fzYlZfkbw5bJh+yMdQZLPJMUZ
	TqacTBCXjOWzytK+P2L42Fr43BD6x7zF9SiwU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=skBlzuVvyigwxQEmpSpoQ3q8QpRYmFDrt7qi8JVr41Zkqgniq2YNuM8FDJzkeI7M4y
	6pg8Z8+rZDvQh8SWBsRAik5m9YPSqg9dX6kra4qU3ZPLCkAaweSVs9W+DtYf5ODYirbO
	kTkQrxPDQV3Yd1kGFun740zsWHBYaxsVG8ptc=
Received: by 10.110.31.5 with SMTP id e5mr3674724tie.1.1214739793411;
	Sun, 29 Jun 2008 04:43:13 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 29 Jun 2008 04:43:13 -0700 (PDT)
Message-ID: <ca0f59980806290443l608efdefq2782f90d316e5daf@mail.gmail.com>
Date: Sun, 29 Jun 2008 19:43:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080629112314.GB2347@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
	<ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
	<20080629112314.GB2347@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows in
	macbook)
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
X-List-Received-Date: Sun, 29 Jun 2008 11:43:18 -0000

On Sun, Jun 29, 2008 at 7:23 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jun 26, 2008 at 11:34:07PM +0800, Bean wrote:
>> On Thu, Jun 26, 2008 at 10:13 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> > On Wed, Jun 25, 2008 at 04:11:18AM +0800, Bean wrote:
>> >> Hi,
>> >>
>> >> This patch fix two problem that can cause problem for grub-pc in macbook.
>> >
>> > Somewhat unrelated but, it just made me remember:
>> >
>> > I received reports that performing the keyboard workaround for macbook
>> > twice would hang GRUB.  This is typically done when chain-loading GRUB 2
>> > core.img from GRUB Legacy.
>> >
>> > Does this sound plausible?  Is the workaround in GRUB 2 meant to support
>> > system states in which it has already been performed?
>> >
>>
>> The keyboard patch for grub2 should not affect system state. It's
>> basically a polling mode read, with halt to prevent busy waiting.
>> Also, I have tried chainloading core.img from grub2, and it works
>> fine.
>
> Strange.. does it work for you if you chainload it from GRUB Legacy?

Hi,

But grub legacy should have the keyboard issue as well, is there a
patch for it ?

-- 
Bean


