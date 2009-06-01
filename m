Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8ss-00075C-4B
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:53:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8sp-00072F-K0
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:53:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8sk-0006zX-UL
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:53:03 -0400
Received: from [199.232.76.173] (port=48848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8sk-0006zU-P2
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:52:58 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:44372)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio.salvador@gmail.com>) id 1MB8sj-0002DR-VK
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:52:58 -0400
Received: by qyk14 with SMTP id 14so11594138qyk.14
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 07:52:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:from:to
	:subject:organization:references:x-url:x-attribution:date
	:in-reply-to:message-id:user-agent:mime-version:content-type;
	bh=p4O6fHlYFh0JEZODFdphTHZ2RVFOjmaO3hycAP05sdU=;
	b=ICm5IkP0UJBI4WQLjidlHSKD5q+iW6ey/11Mwo7abA3xQJyvDAZ+EFwq7tiMzEXIuo
	MsVun0MWDm/cERDcBec6O7Pdco8AMzkfjEglGu87bkZ+Tf1JAzii2BYqxeSUmwHqgaoH
	hP7hCG2SUm/iTlfcomk3Zk5AApyRk8qJSDpz4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:from:to:subject:organization:references:x-url:x-attribution
	:date:in-reply-to:message-id:user-agent:mime-version:content-type;
	b=msRDMjy/Yud7Njc7BpgvOjx/SzaRB33TxXSM35814fOo+6IFHQdwwyIoFBuWSEZBPk
	jt9quW5HK1Yi30pQuT7QPIUBmqazFTP4GL99KuNP95Ckkxo/H7k71siCGm3FSdfvNYn4
	EWvi9+RausL7YolosCSDQLWwkKkd1KDHk54u4=
Received: by 10.224.89.18 with SMTP id c18mr5581498qam.370.1243867976954;
	Mon, 01 Jun 2009 07:52:56 -0700 (PDT)
Received: from ossystems.com.br (201-40-162-47.cable.viacabocom.com.br
	[201.40.162.47])
	by mx.google.com with ESMTPS id 4sm13638176yxj.12.2009.06.01.07.52.55
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 01 Jun 2009 07:52:56 -0700 (PDT)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
Received: by ossystems.com.br (Postfix, from userid 1000)
	id 74A2D610C7E; Mon,  1 Jun 2009 11:53:14 -0300 (BRT)
From: Otavio Salvador <otavio@debian.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Organization: O.S. Systems Ltda.
References: <1243863443.11160.10.camel@mj>
	<d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Mon, 01 Jun 2009 11:53:14 -0300
In-Reply-To: <d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
	(Vladimir Serbinenko's message of "Mon, 1 Jun 2009 16:22:12 +0200")
Message-ID: <87eiu4ngyt.fsf@neumann.lab.ossystems.com.br>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.0.94 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 14:53:04 -0000

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> I say we should go for git. It would safeguard us from possible future
> problems with savannah as we can easily switch between different git
> mirrors. Additionally the main argument not to switch to git was that
> it doesn't give much benefit considering the effort. Now when it's
> more effort to have a complete svn rather than git I think git is
> better solution

+1 :-)

-- 
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


