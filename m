Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8xi0-0004o8-8q
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 09:28:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8xhx-0004mN-Uj
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:28:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8xhx-0004lY-3M
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:28:17 -0400
Received: from [199.232.76.173] (port=53876 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8xhw-0004lF-N5
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:28:16 -0400
Received: from po-out-1718.google.com ([72.14.252.158]:57337)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8xhw-00056g-LG
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:28:16 -0400
Received: by po-out-1718.google.com with SMTP id c31so11577601poi.1
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 06:28:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=9ycq4Q/ckecgiZTg2deC7Vtoo3FAOFVuiDW8zqJ6jrE=;
	b=CNiDOSzm/CG49wD7wJyy28lXJs3VXUcGb2KWF2Ehzvs1SEt6+e1wOzfigZbFO71Wbq
	QEzfdznkSw/c1coB1IlR4h9pHVwp2gnfJw/PM+WKdQ1N2jEKUaxFUO0Co4Wcdy7GFj0L
	uARHMreSXEJ7eF1buB9y69RS5417H2n8owpww=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Enc2mg0kl3N/eyqQjHXrnruhArc7VNJdxfUkFLgfOO3kBS30EEsdhxyk8nFs3laXtP
	Q01HyybgaoshQYtNyAk92Ek2ohgJ0MHto/twhMczVP391WIlkFiEn8KNF9tHtvcBl83C
	53+0MUDofsw2rpcp9b3crxlmacu99M7NgVG1w=
Received: by 10.141.146.4 with SMTP id y4mr5260021rvn.272.1213795695461;
	Wed, 18 Jun 2008 06:28:15 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 18 Jun 2008 06:28:15 -0700 (PDT)
Message-ID: <ca0f59980806180628x4f5f8d51u233401f9c08d586c@mail.gmail.com>
Date: Wed, 18 Jun 2008 21:28:15 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806180612j672d2d63oc90fccb84da4b9c1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080615174819.GA3506@thorin>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
	<1213758847.6330.59.camel@localhost> <1213760967.2940.8.camel@rd>
	<1213789226.7112.29.camel@localhost>
	<ca0f59980806180612j672d2d63oc90fccb84da4b9c1@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 13:28:19 -0000

On Wed, Jun 18, 2008 at 9:12 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> We also need to consider how close it's to the upper limit, 32256,
> which is the available free space in the mbr. To access partition with
> lvm and raid enabled, we need to use:
>
> biosdisk pc ext2 fshelp lvm raid
>
> If you rerun the test using the above modules, you will notice that
> besides lzma, others are close to the upper limit.

Also, ext2 is not the only fs that can be used to install linux, some
system may prefer to use xfs or reiserfs, which requires even more
space that ext2.

-- 
Bean


