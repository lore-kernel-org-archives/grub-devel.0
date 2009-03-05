Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lf6Dv-0005r6-5g
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2009 00:34:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lf6Dr-0005qb-W1
	for grub-devel@gnu.org; Thu, 05 Mar 2009 00:34:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lf6Dq-0005qN-3k
	for grub-devel@gnu.org; Thu, 05 Mar 2009 00:34:19 -0500
Received: from [199.232.76.173] (port=39095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lf6Dp-0005qK-TV
	for grub-devel@gnu.org; Thu, 05 Mar 2009 00:34:17 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:33443)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lf6Dp-0005yO-Ji
	for grub-devel@gnu.org; Thu, 05 Mar 2009 00:34:17 -0500
Received: by gxk4 with SMTP id 4so235528gxk.18
	for <grub-devel@gnu.org>; Wed, 04 Mar 2009 21:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=bR58w/jWOTWvygVWU5ZiBlnAqiIVM/974f+qUe9PBHE=;
	b=XWHJsb5PB/IDY0uhx8dl2PU0S13QumJq1hVu2X1fHQKfDSYYVz/NVoigcD/lL4Jur6
	TTH0LixnR3Fqe8vzSNutbq2TK/SmeBSBTpOVUEcmGvPHDR+EZ8YHmBoaTb2BCf7LXJgt
	Mm0PF0IiASNFihOqtPv/OxO6Bzx4Mb7kkyvlc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AEvj9FgnsEqJxTm+BU9noxKdbqcR3RLf390sNJVR4+xSuXN+XxmcZBeRYbKAxCVTl4
	8Y3Oz5PZfkrHIDd2MovuSNZA0fIJT+n1+CZlZ1qAtbqnY7Mmh6ZDRAFBcc2G0Jw1RuFM
	ahVFvDGZ0U1CmqsrUOfcL5LBOOM0Fak6weidQ=
MIME-Version: 1.0
Received: by 10.110.53.14 with SMTP id b14mr1163809tia.17.1236231253370; Wed, 
	04 Mar 2009 21:34:13 -0800 (PST)
In-Reply-To: <20090304205511.GB31201@thorin>
References: <ca0f59980902120401y1c4f0bd3ga60c9e0962c56d40@mail.gmail.com>
	<1234624271.3443.2.camel@fz.local>
	<ca0f59980902140728q1e3907c2m5f975519319499dd@mail.gmail.com>
	<4997C512.8040808@nic.fi>
	<ca0f59980902150058o7e830b37r3c9731f21e33f193@mail.gmail.com>
	<ca0f59980902150714k216951dfu2983bcd7de7cf294@mail.gmail.com>
	<20090227195422.GB31629@thorin>
	<ca0f59980902272141h2c4c8320o961c967eb2c688ef@mail.gmail.com>
	<ca0f59980903010952o372c2d07v287dcbea7416cbc4@mail.gmail.com>
	<20090304205511.GB31201@thorin>
Date: Thu, 5 Mar 2009 13:34:13 +0800
Message-ID: <ca0f59980903042134t1ebdbf4fjcd53ccc93257b145@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handler support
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
X-List-Received-Date: Thu, 05 Mar 2009 05:34:20 -0000

On Thu, Mar 5, 2009 at 4:55 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Mar 02, 2009 at 01:52:21AM +0800, Bean wrote:
>>
>> Hi,
>>
>> Fixed and committed.
>
> So what happened to the terminal module? =A0Is there a new way to change
> terminals? :-)

Hi,

Handler is the new generic handler manipulation command, for example:

handler terminal_output gfxterm

is the same as:

terminal_output gfxterm

The handler module also export command terminal_input and
terminal_output for backward compatibility, so you can also use the
old command.

--=20
Bean


