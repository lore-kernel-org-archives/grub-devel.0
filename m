Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXGpJ-0001mF-Hp
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 08:35:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXGpI-0001lG-7e
	for grub-devel@gnu.org; Tue, 10 Oct 2006 08:35:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXGpG-0001jw-Jg
	for grub-devel@gnu.org; Tue, 10 Oct 2006 08:35:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXGpG-0001jm-49
	for grub-devel@gnu.org; Tue, 10 Oct 2006 08:35:14 -0400
Received: from [64.233.182.187] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXGx2-0001qC-4Z
	for grub-devel@gnu.org; Tue, 10 Oct 2006 08:43:16 -0400
Received: by nf-out-0910.google.com with SMTP id x4so394954nfb
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 05:35:12 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=XZ93xj6ZhifM7MCv5HQ10MiqkK1mA4zbON6tUPeK9Fu++vKb8rruyU1vgYFVDfIg1o6hQEBJXsCgWjjAMhl9gVELGEukGwCSsnHfP6Qaceyyacd8rQsNtAWr1HJFyNjXQEVdC+3z+yawPo0wsL6ZVQ6VV0OemgskoCN/3GF614Q=
Received: by 10.78.97.7 with SMTP id u7mr5771212hub;
	Tue, 10 Oct 2006 05:35:12 -0700 (PDT)
Received: by 10.78.128.1 with HTTP; Tue, 10 Oct 2006 05:35:12 -0700 (PDT)
Message-ID: <67d53e40610100535t1a01b786w2576f06172444987@mail.gmail.com>
Date: Tue, 10 Oct 2006 15:35:12 +0300
From: "Markus Laire" <malaire@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <Pine.LNX.4.64.0610101554340.28116@boston.corp.fedex.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
	<Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
	<1160454731.32244.6.camel@diesel> <87ejtg1x3n.fsf@xs4all.nl>
	<Pine.LNX.4.64.0610101554340.28116@boston.corp.fedex.com>
Subject: Re: how to increase commandline size (patch + changelog)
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
X-List-Received-Date: Tue, 10 Oct 2006 12:35:16 -0000

On 10/10/06, Jeff Chua <jeff84@silk.corp.fedex.com> wrote:
> Agree. So, standard 255 is ok, but then it'll be nice to allow user to
> compile "grub2" to expand the commandline. I don't know whether any
> distributions expand more than 255 characters.

At least Knoppix 4.0.2 uses a patch to extend the boot commandline to
512 characters.

-- 
Markus Laire


