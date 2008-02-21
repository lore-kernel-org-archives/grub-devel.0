Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JS1pU-0007qE-R0
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2008 22:10:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JS1pT-0007oM-Bg
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:10:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JS1pS-0007nE-IS
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:10:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JS1pS-0007n3-EN
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:10:34 -0500
Received: from ti-out-0910.google.com ([209.85.142.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JS1pR-0006TZ-WE
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:10:34 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1428216tia.10
	for <grub-devel@gnu.org>; Wed, 20 Feb 2008 19:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=RDN3XWo45uf8ltsxnswxMXhApA75dORhw3BfSrCEZvQ=;
	b=LXKt6n3j6Q6edafu1WXelnHNLjtKSjZQByABQfmbQ8230fyjRauWtmzOtzwsajIVb/7Z4RzDXwjEx1EI1EjeJj6/HkpaqOXt8SaHh+SmTFfh1OcroA4fohmGhQqjmLUzgVKG+Vfn3vpptEB2iwqsQ/jxBZiZDyVJgq5fDeOqyu0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AQKOhIFU+4/sRfUeEILj9nVTZyOrtziPAUb1TfxzXBogfHFSeh20xzoes/oxQjC4Fcb1TWui618wt/0EOrv28vjgfCinvJq3sDGMVwCWWDONkxx5MIe1O6/O4seBYAcRjHFfm5BrekA0SLfljLajJHCql53QNs8FOiHn3VbglzA=
Received: by 10.110.92.8 with SMTP id p8mr6405052tib.23.1203563430639;
	Wed, 20 Feb 2008 19:10:30 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 20 Feb 2008 19:10:30 -0800 (PST)
Message-ID: <ca0f59980802201910v72d2578l3fd3dbc8c8c9973b@mail.gmail.com>
Date: Thu, 21 Feb 2008 11:10:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fpigjk$s32$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fpigjk$s32$1@ger.gmane.org>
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
X-List-Received-Date: Thu, 21 Feb 2008 03:10:35 -0000

On Thu, Feb 21, 2008 at 8:29 AM, walt <wa1ter@myrealbox.com> wrote:
> I just built grub2 from cvs to try all of Bean's wonderful work
>  with BSD/UFS and aout.  I added no patches, and built on linux.
>
>  Everything seems to work very well indeed, except that the 'aout'
>  command is still not available to me at the grub2 shell prompt.
>  It just doesn't appear on the list of available commands when I
>  hit 'tab'.
>
>  Grub2 is very close to being ready for prime time on pc/x86, so
>  I'd like to find and fix this one little problem before I start
>  using it as my real boot program.
>
>  Can anyone confirm my result using plain vanilla grub2 from cvs?

Unlike the first version, aout is not a standalone command now, it's
just some helper function used by the bsd and multiboot module.

-- 
Bean


