Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZnPR-0006zJ-SZ
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 09:56:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZnPP-0006yU-NL
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:56:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZnPM-0006yG-Br
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:56:03 -0400
Received: from [199.232.76.173] (port=48165 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZnPM-0006yD-5M
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:56:00 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:40756)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZnPL-0003sT-Ly
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:55:59 -0400
Received: by ti-out-0910.google.com with SMTP id u5so872672tia.10
	for <grub-devel@gnu.org>; Sun, 31 Aug 2008 06:55:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=8OzQrmQK/JmLsRle5ybn3UCo0lI/vSAkcvqV201LqCM=;
	b=KWxhcboh4XOdNkslu+EHrCTWyxFf7DdM4cREfugXT87yWjm9iaO5Ochtj8mfJtEXmq
	dXFUsm3GT8eQlu4xMZIc7E0h0n/GN8CPnuZYsr60j6xBqJg1RqoZhXbkprwgZn1NxTsH
	MW5bkErLa8qRN/P+cDw40MmoxM+chnIeCQyKU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=n2tyGEtlB3KJwYqrtBUBSmbg8D1hzdtMKarWJKeRoSOm7E/P/wQ/eq4Wo+kmp3qBYs
	5L/KcKEUUy3XQH0I2ymm1PtnuwVp3Sf9i3ExI/G5emSgX86o9P1K9o0xjv5V5Jva4fDI
	4vLlxVAPgkDcsbsNwH6qr6ai7C+cUDX4NrW54=
Received: by 10.110.53.14 with SMTP id b14mr6171981tia.8.1220190957606;
	Sun, 31 Aug 2008 06:55:57 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Sun, 31 Aug 2008 06:55:57 -0700 (PDT)
Message-ID: <ca0f59980808310655v298b62d1q209a6fd132bd6943@mail.gmail.com>
Date: Sun, 31 Aug 2008 21:55:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080831133000.GB2688@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
	<20080830124058.GI16775@thorin>
	<ca0f59980808300815r4756e449n2a1e6fec6d974a84@mail.gmail.com>
	<20080831133000.GB2688@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: Move kernel to upper memory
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
X-List-Received-Date: Sun, 31 Aug 2008 13:56:04 -0000

On Sun, Aug 31, 2008 at 9:30 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Aug 30, 2008 at 11:15:35PM +0800, Bean wrote:
>>
>> gcc hello.c -o hello -lgrub2
>
> Ah, what I meant about linking was to make it easy to link external code into
> GRUB modules.  Standalone executables sound more overkill to me.

Hi,

Yep, I know. My point is, if we provide a properly wrapper, external
tool can be built as grub module as well as standalone executable.
This make it easier to debug the code (similar to grub-emu).

-- 
Bean


