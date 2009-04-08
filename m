Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrYpI-0003wm-RM
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2009 10:32:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrYpG-0003vM-BI
	for grub-devel@gnu.org; Wed, 08 Apr 2009 10:32:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrYpA-0003sa-Uz
	for grub-devel@gnu.org; Wed, 08 Apr 2009 10:32:25 -0400
Received: from [199.232.76.173] (port=54798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrYpA-0003sN-Jn
	for grub-devel@gnu.org; Wed, 08 Apr 2009 10:32:20 -0400
Received: from web42102.mail.mud.yahoo.com ([209.191.86.235]:40080)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <mr_hyro@yahoo.com>) id 1LrYpA-0006mT-68
	for grub-devel@gnu.org; Wed, 08 Apr 2009 10:32:20 -0400
Received: (qmail 55336 invoked by uid 60001); 8 Apr 2009 14:32:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1239201138; bh=6ooYTUSyycAJfo6hnX8ZsfN4JAedr8WfJccDso1yRU0=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=PxzORIpBlEI8ucqC2heT0X2QYFoeWfNE+xQ2CDzxBRjKZ+M72watUkIvX4vi7uiP+TB3ynsKkvFg2UnG3hr6oEVMYThlnWblEY/l+QSh9F2EtnK9Yb2nN6szMhYgH/8UXrcPiqU8nNXVwUuOCAPwCb7RVdoUtywSO36mzWLLqMg=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=TnLzcsL71fYJe+MZrnNHxgXE8lAnlWaIYTfVZTYZP0stdlEWvk8k5GssTDVWEqMCZT5lg9vB7na6LnS7MSE42gogQWG5A/5wm1jaeNWiHCLW+K6a/J6n7gTeq16Tg+YTy6TMeH2kqviD8iYVN09rxn28XIrMHWtPJvoYwzWKEWs=;
Message-ID: <824367.34473.qm@web42102.mail.mud.yahoo.com>
X-YMail-OSG: jUAgiE8VM1kyqUadhG0EEvXHpSmRs015IfmgQ9QawgDRPbOYZRU2XG.qSZ1_qnafN03fy05Pt5y7QOgHyg03M4CDKt2teXcXDNzSMmrQCPcSl4aPJvkkD51bRSkTOqduaPmv1v06EZCU_WsyCtKx_wathG4kFH5jCdvalXGXXPENutEa7rQ67nl9DMaaZLoJyXRgfRDf6v1lj605vIB0786oLoL9KlQ.TNb3sdd7oGLhl3E_d4HCCt9vQ4ZngjVjoUgYn8CylP03NKZ4TRQLNZno.Z0pa_J3_4xyOaMF7YXeYHw-
Received: from [75.147.75.137] by web42102.mail.mud.yahoo.com via HTTP;
	Wed, 08 Apr 2009 07:32:18 PDT
X-Mailer: YahooMailClassic/5.2.15 YahooMailWebService/0.7.289.1
Date: Wed, 8 Apr 2009 07:32:18 -0700 (PDT)
From: Andrey Shuvikov <mr_hyro@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: stat for FreeBSD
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
X-List-Received-Date: Wed, 08 Apr 2009 14:32:26 -0000




--- On Mon, 4/6/09, Yoshinori K. Okuji <okuji@enbug.org> wrote:

> From: Yoshinori K. Okuji <okuji@enbug.org>
> Subject: Re: stat for FreeBSD
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Date: Monday, April 6, 2009, 8:35 PM
> On Tuesday 07 April 2009 00:48:37
> Andrey Shuvikov wrote:
> > Here is the patch against the latest revision to make
> grub-probe working on
> > FreeBSD. It includes this ioctl call, FreeBSD device
> names parsing, and
> > accounts for the fact that disk drives are character
> devices under FreeBSD.
> 
> Do you have an account on Savannah? I can have you to check
> it in yourself. ;)
> 
> Regards,
> Okuji
> 
> 

No I don't have an account. I was just trying to compile Grub2 under FreeBSD. :-)

Regards,
Andrey


      


