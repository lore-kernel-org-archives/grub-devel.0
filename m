Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDww6-0007Sp-78
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDww5-0007Ri-49
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDww2-0007Pc-Sc
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:27 -0400
Received: from [199.232.76.173] (port=32979 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDww2-0007PQ-DU
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:19086)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KDww2-0000Hu-Gs
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:26 -0400
Received: from rv-out-0708.google.com ([209.85.198.241])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDww0-0002JF-H4
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:24 -0400
Received: by rv-out-0708.google.com with SMTP id k29so312739rvb.6
	for <grub-devel@gnu.org>; Wed, 02 Jul 2008 00:39:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=y7B28EpUyG5vQSGh4sY3uo/UFCpgCXj47p34pUU/QNE=;
	b=wtFTOWOD+1GAFKzptfM8enYTXtE+2U8fuvALCVNeOE/tSHzwUJEZDf+GDKPpOU/bFt
	or14Bj/7ejJ1ql5ICnzDuqkdvpqdOLaTOKXykLgk9X0/tRQAxpZ7gqAQxhGAvtF89h34
	dGxK46/NsTW5/H2OhAJTCjTQmGVR5UWu7NvYg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=MIUb/58VwDQ1jj3BJcHQo1a3sawEAYD638WCrH0qQBruaGNmlNSrwAoeK2LcyCW62N
	75FjnKc9Nlo5miUzhvfxqd15czTEF0gDgcppyUPyQtI54SEoUz5SYYoTF+WsqXikhPpj
	+SjkRCZG3g4M4iATZiwcvWoMujdlnQBCTGDzE=
Received: by 10.141.163.12 with SMTP id q12mr4194739rvo.190.1214984362185;
	Wed, 02 Jul 2008 00:39:22 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 2 Jul 2008 00:39:22 -0700 (PDT)
Message-ID: <ca0f59980807020039y736e25f1v4f2eb3aeaff7df45@mail.gmail.com>
Date: Wed, 2 Jul 2008 15:39:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080701155603.GB6985@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
	<20080617173900.GA21729@thorin>
	<ca0f59980806171045y3da6fcf7k3919e1b91e1b4e3b@mail.gmail.com>
	<ca0f59980806300308n7736b0b9ma97d6cc9d92771eb@mail.gmail.com>
	<1214843022.16588.0.camel@dv> <20080701155603.GB6985@thorin>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Patch for the open hackware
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
X-List-Received-Date: Wed, 02 Jul 2008 07:39:29 -0000

On Tue, Jul 1, 2008 at 11:56 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Jun 30, 2008 at 12:23:42PM -0400, Pavel Roskin wrote:
>> On Mon, 2008-06-30 at 18:08 +0800, Bean wrote:
>>
>> > If no one objects, I'd like to commit this soon.
>>
>> No objection from me.  I was about to ask you to commit it.
>
> No objection either

Committed.

-- 
Bean


