Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsOgQ-0007zU-VC
	for mharc-grub-devel@gnu.org; Fri, 10 Apr 2009 17:54:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsOgP-0007xK-KH
	for grub-devel@gnu.org; Fri, 10 Apr 2009 17:54:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsOgL-0007pB-Rb
	for grub-devel@gnu.org; Fri, 10 Apr 2009 17:54:45 -0400
Received: from [199.232.76.173] (port=50248 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsOgL-0007or-Ku
	for grub-devel@gnu.org; Fri, 10 Apr 2009 17:54:41 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:35650)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dnebdal@gmail.com>) id 1LsOgL-0006EC-5q
	for grub-devel@gnu.org; Fri, 10 Apr 2009 17:54:41 -0400
Received: by ewy4 with SMTP id 4so1551283ewy.42
	for <grub-devel@gnu.org>; Fri, 10 Apr 2009 14:54:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=cE9jsARbGp2LUTQzJeSiWN/EyPbCCxwFewacSLl1R9w=;
	b=grm9vJnAeUdD3etwyZ2KpY0RYFfGINeQ0qNKfzt9TLdpv4Gt7NEfLL5NMu376+WqD5
	M5n/KFQURbnrlU71HnOB4OQ/uScYEk5sH+uDgFmJjV/daAGzjm5s/IkkozEdFuea7hcw
	DOXPBk0OH1wlWmUeFKv2bANQTzC+erpYRRIC4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=gk0KSfdjHmogxzqOCRD2WzNz9sizXrNqmx2cGyl3o93FcP8sXn1tZyszRP0CpRdCOt
	MemgWdCYjuB1WL4yo+WhyQYl4S8AgqRpZUajSCKQcL9g1+4FIyTSP0EjI0z0wBPxhVWF
	WF24LDT18XDVOvYCcH1OwJH6yDLeBzKCIBjSE=
MIME-Version: 1.0
Received: by 10.216.13.75 with SMTP id a53mr990404wea.22.1239400480039; Fri, 
	10 Apr 2009 14:54:40 -0700 (PDT)
Date: Fri, 10 Apr 2009 23:54:40 +0200
Message-ID: <f8b073790904101454k27ff78b1nc415c70194d8e159@mail.gmail.com>
From: Daniel Nebdal <dnebdal@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Fri, 10 Apr 2009 21:54:45 -0000

Bean wrote:
> Hi,
>
> Please try the btx loader in /boot/loader, which I believe to be
> 32-bit even in amd64 freebsd. The btx loader is an a.out executable,
> grurb2 has supported for it already.

Ah, just noticed I replied to this before subscribing, so the copy to
the list bounced.
Let's try again.

The BTX loader starts, yes - but the reason I'm using GRUB2 in the
first place is to skip it,
since it doesn't seem to support logical partitions.

-- 
Daniel Nebdal


