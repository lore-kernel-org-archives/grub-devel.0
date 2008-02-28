Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUhBy-0006mB-WF
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 06:44:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUhBw-0006kG-FV
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:44:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUhBu-0006iE-Oh
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:44:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUhBu-0006i9-La
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:44:46 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JUhBu-0003TM-86
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:44:46 -0500
Received: by ti-out-0910.google.com with SMTP id a20so2923513tia.10
	for <grub-devel@gnu.org>; Thu, 28 Feb 2008 03:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=5gTgXsUVd2QTP/BdsLHt7n88m2++xsj4+ai5OAsdf3g=;
	b=CuHWIzxrHZ+m8ophket3/gtThbMVD5Qdfee6jAhP0J5pwwaJwx2eCyAnCLcUps7uM05zTMn1LsRrTopzE25ajZXsVqMqJ95JpgJIq7D7OxvaJwTId8VjVLWX7WWlul5kFcTzW6DF0z9sphjDhFYa2c2RpI4lOHJlQ4OX7RA4Xns=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ew6v6teGs3L4tw0/JwwlyyPP7ctQ8U2U15I4BoWc70G7+ateRWtWo+XuYELMyZPYmdI2AdT5nKZzxdR0A4ifkYWodyqI2TUl7ylc5oQYe8KbqSI1J8Fx3hx+0IyrS7Usfx3AJ8evzRjO3HHur1XaJM19/IJ3YnyPLM8Uv8QU+Yg=
Received: by 10.110.53.14 with SMTP id b14mr6882244tia.12.1204199083689;
	Thu, 28 Feb 2008 03:44:43 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Thu, 28 Feb 2008 03:44:43 -0800 (PST)
Message-ID: <ca0f59980802280344p49982ca4q92e1b4b0fed9bc6f@mail.gmail.com>
Date: Thu, 28 Feb 2008 19:44:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080228102505.GG350@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fpigjk$s32$1@ger.gmane.org>
	<ca0f59980802201910v72d2578l3fd3dbc8c8c9973b@mail.gmail.com>
	<fpl9cd$1p2$1@ger.gmane.org> <20080224152927.GE25984@thorin>
	<fpvllf$tkq$1@ger.gmane.org>
	<ca0f59980802252219v5ac3252dibb98a1927cd4bb92@mail.gmail.com>
	<20080228102505.GG350@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Anyone using the new aout support?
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
X-List-Received-Date: Thu, 28 Feb 2008 11:44:49 -0000

On Thu, Feb 28, 2008 at 6:25 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Feb 26, 2008 at 02:19:41PM +0800, Bean wrote:
>  >
>  > 10_xxx are scripts that output menuentry for a specific os. For
>  > example, for 10_freebsd, you first check for boot files like
>  > /boot/loader and /boot/kernel/kernel, if they exist, then the system
>  > could be freebsd. Then, you output the menuentry to load this os. You
>  > can check 10_linux to see how to write it.
>
>  You provided the mechanism to boot either /boot/loader or /boot/kernel/kernel,
>  which do you think is more suitable for 10_freebsd to pick as default?

/boot/loader is better, because it allows boot time configuration
using /boot/loader.conf.

-- 
Bean


