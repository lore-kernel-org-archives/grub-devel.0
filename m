Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJ3s6-0006zh-5z
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 07:09:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJ3s2-0006wX-RI
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:08:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJ3s0-0006ue-2g
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:08:57 -0400
Received: from [199.232.76.173] (port=46240 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJ3rz-0006uO-Gs
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:08:55 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:55957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1MJ3rz-0006BU-1r
	for grub-devel@gnu.org; Tue, 23 Jun 2009 07:08:55 -0400
Received: by fg-out-1718.google.com with SMTP id l26so118569fgb.7
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 04:08:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=bto2HUtcuF2f+zfd/7mDaCuZqlSCn6pJX94KN61rtw8=;
	b=nqsseKl9mJQ1xhUPRjDwsAjgz8eYOIgUhoPoaSbRWIkgAk+jzN3HpHa839+Gk0Asyk
	XZ8jy8qe8uI2UVlTF6jjEOJFLCtD1Y75Kn+7n0rElcGJnNuguPDwShG39y+Ba5KNCq3Q
	+gzgSVHlwoaTX6wVfVIJXntcGFtrRGdHPpjn8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=mJFduZ5LplAlephZtOrDNzsGVr+TmA/XOqA2Z048TgmtmHkK/gA4xHnEZpLrFFU0jB
	4LAe0TZ3TRQ5zu7786CULMSJhC3fRWAO2bNhgMWqhiNveJvu/Ox8iSyWU127rqoWv9oe
	4pywRF8+AJYhZDNs9reSNdj+4MB7uUlhH/tXM=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.92.9 with SMTP id p9mr8885fgb.15.1245755332007; Tue, 23 Jun 
	2009 04:08:52 -0700 (PDT)
In-Reply-To: <4A409A6F.109@ed.ac.uk>
References: <4A409A6F.109@ed.ac.uk>
Date: Tue, 23 Jun 2009 13:08:51 +0200
X-Google-Sender-Auth: bdb809beb36cd965
Message-ID: <acc911d90906230408r609e798fk2745df749076d97d@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Compile success on Mac iMac8,1 10.5.7 Xcode 3.1.3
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
X-List-Received-Date: Tue, 23 Jun 2009 11:09:00 -0000

not as far as I know. objconv is specifically needed for conversion,
and it was noted in the apple gcc patch that it needs objconv (to work
at all) so no surprise there. good that it works for you though.

On Tue, Jun 23, 2009 at 11:03 AM, James Jarvis<James.Jarvis@ed.ac.uk> wrote:
> Hope this is useful as a test case:
>
> Sucessful build of grub2 on Apple Mac OS X
>
> Grub version: SVN 2364
> Model: Imac 8,1
> OS: Mac OS X 10.5.7
> Boot ROM Version: IM81.00C1.B00
> Xcode: 3.1.3
> Target: efi, 64 bit version
>
> Resulting efi grub works to boot MacOSX
>
> Caveat: configure gave warning about objconv. Needed to download and compile
> objconv from http://www.agner.org/optimize/ (use g++ line in README and
> install reulting objconv to /usr/bin). Is there an Apple equivalent of
> objconv???
>
> James
>
>
>
>
>
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


