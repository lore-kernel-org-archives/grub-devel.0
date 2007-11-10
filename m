Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqwLB-00021s-FH
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 14:50:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqwL9-0001zV-Aj
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:49:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqwL7-0001ye-PN
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:49:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqwL7-0001yT-I4
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:49:57 -0500
Received: from nz-out-0506.google.com ([64.233.162.231])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregg.drwho8@gmail.com>) id 1IqwL7-00053M-6J
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:49:57 -0500
Received: by nz-out-0506.google.com with SMTP id f1so650528nzc
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 11:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=8nqUMEtwgcxBqyaV3sexWwFW7pHC7XvjG/HB6iePEps=;
	b=e27+deXWSekOrWL4Ekuty5YlLr5zzolZtTc1sKrYgRVhnV5OlyChnHY+Jt4EzliUwzwYP+BH88zTWhfocv3xUp+celi/LDuV9iY8nzwhQnRgwn5Mz62abDmKeDQZ41wyLyY0nr4Xra+07mdJP1b3TMq4U6anVQRuRf7UVwDQkUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UUlDG9rYu3uK2ed4eY+M/m67HJoxpsY+4OdOyrO3LrKYa3YXDef4RgcXE98VmYSF9zwU/jeaDJqhaNZ8w6KeYhKjYfBRWKq9DD6a51ALI2K8IUhpIy0Yg1j3ucTXOKi0J/Q8a2NWVtAsYYflxzRG7cP+cf5R1eqt+ZLZCH9I1x0=
Received: by 10.142.237.20 with SMTP id k20mr819599wfh.1194724194881;
	Sat, 10 Nov 2007 11:49:54 -0800 (PST)
Received: by 10.142.90.12 with HTTP; Sat, 10 Nov 2007 11:49:54 -0800 (PST)
Message-ID: <18d205ed0711101149m6cee5e8bg628a705a2979fd0d@mail.gmail.com>
Date: Sat, 10 Nov 2007 14:49:54 -0500
From: "Gregg Levine" <gregg.drwho8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87ir4aaqlw.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070703175316.GA2306@ws3.vdp.com> <87ps2kfuza.fsf@xs4all.nl>
	<20070722155546.GB2272@ws3.vdp.com> <87bqe4csu9.fsf@xs4all.nl>
	<20070722163452.GA2311@ws3.vdp.com> <87ir4aaqlw.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Standalone problem to test syntax rules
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
X-List-Received-Date: Sat, 10 Nov 2007 19:49:59 -0000

On Nov 10, 2007 1:43 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> >> In the tarball?
> >
> > Yes.
>
> Could you send the files to the list as attachments?  Or whatever is
> relevant.  tarballs on a mailinglist are very inconvenient. :-/
>
> --
> Marco
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Hello!
I agree! Those things on a list are driving people that way on the
LinuxBIOS list. While I won't name names, I can tell that the
responsible party is leaning towards conventional patches.

There is as it happens a number of places where a blob can be stored
for access by us, should you not be able to host them locally. Of
course I can't recall them, but certainly someone on this list can do
that.
-- 
Gregg C Levine gregg.drwho8@gmail.com
"This signature was once found posting rude
 messages in English in the Moscow subway."


