Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWNsn-0004Ae-UG
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2007 22:27:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWNsm-0004AP-SA
	for grub-devel@gnu.org; Tue, 27 Mar 2007 22:27:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWNsl-00049q-9u
	for grub-devel@gnu.org; Tue, 27 Mar 2007 22:27:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWNsl-00049k-1u
	for grub-devel@gnu.org; Tue, 27 Mar 2007 21:27:27 -0500
Received: from an-out-0708.google.com ([209.85.132.250])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cquark@gmail.com>) id 1HWNqK-0007Af-H8
	for grub-devel@gnu.org; Tue, 27 Mar 2007 22:24:56 -0400
Received: by an-out-0708.google.com with SMTP id b8so2448751ana
	for <grub-devel@gnu.org>; Tue, 27 Mar 2007 19:24:55 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=o6o/Hx/hZ2FNF4KGtkVduQ25M7dNbLkDINyKKLV8mwVVrGktihu9HifF/ZPBm5uTb6EmqH4Dn/TKu3IHyXlx2JP6i3aVZvkFDuI+WQg3ma7KHKhvMicIaZuyA0NiNFMzDUV/T0x2WaarqcH1G2iO4g7UDzz68s1EFxMS87cyZqA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=nLbHiUNK7LHMW2XLSASRPGJ6AqOHtcXqFf5LU5CR2G3guI4xFrslPL85PHHBtAeGPFTBF6NnCDAaArMUUwbujXm3nEWsqcGL01X3CgA4ep25HHdKarjVwhbCkjzFPkHl96cfafgATlh4SVf/bCNuMJchJBgoPmQXwrJ924PapmQ=
Received: by 10.100.214.8 with SMTP id m8mr36577ang.1175048695231;
	Tue, 27 Mar 2007 19:24:55 -0700 (PDT)
Received: by 10.100.230.4 with HTTP; Tue, 27 Mar 2007 19:24:55 -0700 (PDT)
Message-ID: <e12e59640703271924l23de8ecew8af0cc3b5fd6491e@mail.gmail.com>
Date: Wed, 28 Mar 2007 10:24:55 +0800
From: "Wei Shen" <cquark@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8459_1453205.1175048695194"
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Wed, 28 Mar 2007 02:27:29 -0000

------=_Part_8459_1453205.1175048695194
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Since it seems that few people like my ideas, I have not apply for them as
SoC projects.

If you think they are helpful. I will still try working on them.

Regards,

Wei


On 3/23/07, Wei Shen <cquark@gmail.com> wrote:
>
> Hi,
> I have two ideas and wonder whether they are welcome as SoC projects.
>
> 1) Simple file editing
>
> I think it is useful to add file edit function to Grub. Thus, if an OS
> config file which is required to boot the OS successfully is mistakenly
> written, we can still correct it in Grub and need not to reboot from the
> floppy or cdrom just for the correcting.
> I know it would greately increase the complexity of Grub to support a
> writable file system. However, if file writing does not change the
> block counts of a file, things are much simpler. Since most config files are
> small (occupying only one block), I think the solution will work.
>
> 2) *addr* option for module command
>
> Add nn option: "*addr* = *value*" to the module command. If the *addr*option is specified, Grub will load the module to address
> *value* instead of the default address.
>
> Regards,
>
> Wei Shen
>

------=_Part_8459_1453205.1175048695194
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Hi, </div>
<div>&nbsp;</div>
<div>Since it seems that few people like my ideas, I have not apply for them as SoC projects.</div>
<div>&nbsp;</div>
<div>If you think they are helpful.&nbsp;I will still try working on them.</div>
<div>&nbsp;</div>
<div>Regards,</div>
<div>&nbsp;</div>
<div>Wei<br><br>&nbsp;</div>
<div><span class="gmail_quote">On 3/23/07, <b class="gmail_sendername">Wei Shen</b> &lt;<a href="mailto:cquark@gmail.com">cquark@gmail.com</a>&gt; wrote:</span>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">
<p>Hi, </p>
<div>I have&nbsp;two ideas and wonder whether they are welcome as SoC projects.</div>
<div>&nbsp;</div>
<div>1) Simple file editing</div>
<p>I think it is useful to add file edit function to Grub. Thus, if an OS config file which is required to&nbsp;boot the OS&nbsp;successfully is mistakenly written, we can still correct it in Grub and need not to reboot from the floppy or cdrom just&nbsp;for the correcting. 
</p>
<div>I know it would greately increase the complexity of Grub to support a writable file system. However, if file writing does not change the block&nbsp;counts of a file, things are much simpler. Since most config files are small (occupying only one block), I think the solution will work. 
</div>
<div>&nbsp;</div>
<div>2) <em>addr</em> option for module command</div>
<div>&nbsp;</div>
<div>Add&nbsp;nn option: &quot;<em>addr</em> =&nbsp;<em>value</em>&quot; to the module command. If the <em>addr</em> option is&nbsp;specified,&nbsp;Grub will load the module to address <em>value</em> instead of the default address.</div>
<div>&nbsp;</div>
<div>Regards,</div><span class="sg">
<div>&nbsp;</div>
<div>Wei Shen</div></span></blockquote></div><br>

------=_Part_8459_1453205.1175048695194--


