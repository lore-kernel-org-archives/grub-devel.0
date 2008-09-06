Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbyYz-0000Yt-L4
	for mharc-grub-devel@gnu.org; Sat, 06 Sep 2008 10:14:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbyYy-0000Xg-9g
	for grub-devel@gnu.org; Sat, 06 Sep 2008 10:14:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbyYw-0000Vb-Au
	for grub-devel@gnu.org; Sat, 06 Sep 2008 10:14:55 -0400
Received: from [199.232.76.173] (port=54157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbyYv-0000VW-Vn
	for grub-devel@gnu.org; Sat, 06 Sep 2008 10:14:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:63817)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1KbyYw-0008WF-12
	for grub-devel@gnu.org; Sat, 06 Sep 2008 10:14:54 -0400
Received: by ti-out-0910.google.com with SMTP id u5so489680tia.10
	for <grub-devel@gnu.org>; Sat, 06 Sep 2008 07:14:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=72aJzyLfeK/4eXbiTlD4erdCKcBTFqT6WGL2VolC6FA=;
	b=d1qgX2cO6MtVdrIuzpJXokK6uNc7kokd+OmlZdRe2g44mONC/XgH29Hrt8arH/N1IE
	wFlWV4wtsBvAqqPDsn2l9OkJfKNRQgg5uh7pihA42Y2keP6GG8DImxYI7rtKmmfzW5CT
	a1k9wpFs+Pv0BpvqSShv/5LyMqEs7/w/Zlaz8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sAKMSX+rvFpNEGxq9gIJq3Q8i4dZk9tviIJXI314VyTimsQtD0eJZIwUFbwC9TSTmP
	Twr9rA4nkS2rEyam3pZr/lxoHlmRp1bjrySjW1kI9ucSBU/ycc8gxDUkrSAb5TBFlYdR
	V3iQ4LDNGhbkxNFw4xfOeUQyEdqIhV439NA9g=
Received: by 10.110.49.2 with SMTP id w2mr3590937tiw.43.1220710490384;
	Sat, 06 Sep 2008 07:14:50 -0700 (PDT)
Received: by 10.110.16.10 with HTTP; Sat, 6 Sep 2008 07:14:50 -0700 (PDT)
Message-ID: <d019d53c0809060714u6364a317hb2b01d52d0b9aeba@mail.gmail.com>
Date: Sat, 6 Sep 2008 19:44:50 +0530
From: BVK <bvk.groups@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080904191932.GA9133@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
	<20080830124058.GI16775@thorin> <48BE6ACD.7090607@symantec.com>
	<20080904191932.GA9133@thorin>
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
X-List-Received-Date: Sat, 06 Sep 2008 14:14:56 -0000

On Fri, Sep 5, 2008 at 12:49 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Sep 03, 2008 at 04:15:33PM +0530, BVK Chaitanya wrote:
>>
>> Since payload(s) needs to be present at their precise positions only
>> after the boot command, we can always deterministically /schedule/
>> memmove operation to be executed as part of boot command.
>>
>> Since boot command is the last command executed by GRUB (correct me if
>> not), we can overwrite any GRUB code/data at that point.  This also
>> needs boot command to exist in low memory.
>
> This is already done.  See grub_multiboot_{forward,backward}_relocator
> variables and how they're used in the multiboot loader.
>

OK, fine :-)


-- 
bvk-chaitanya


