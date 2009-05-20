Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6tSv-00089R-63
	for mharc-grub-devel@gnu.org; Wed, 20 May 2009 17:36:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6tSt-00088p-RS
	for grub-devel@gnu.org; Wed, 20 May 2009 17:36:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6tSq-00086l-0E
	for grub-devel@gnu.org; Wed, 20 May 2009 17:36:43 -0400
Received: from [199.232.76.173] (port=41455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6tSp-00086i-Ou
	for grub-devel@gnu.org; Wed, 20 May 2009 17:36:39 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:48387)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <umphress@gmail.com>) id 1M6tSp-0008PK-Dj
	for grub-devel@gnu.org; Wed, 20 May 2009 17:36:39 -0400
Received: by ewy6 with SMTP id 6so895797ewy.42
	for <grub-devel@gnu.org>; Wed, 20 May 2009 14:36:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=nxOxxoGdoT20JnN7/iJV+k76UupC5j5LVd2FVdmbkdE=;
	b=efEHAl2FvZk8FEru4MZteibzXDm2akEuL4qoh0oJrR+i/5ZMEj8I1QUz5Z4Hr5FMWK
	ZCwZKXWVeGqMW7J+z1n13pyC+O93XurI16BQQsH3TDbRPViJ5jr+WI0klvbxRenzbjxx
	7emRGdUUwFa4nSMYKS5xWb2hEIWuL3vVsVGtU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bfk+EohJLrHv/3698FHIZMXMWm5kgzj9nzGgh6aAXswuFEBOz8an6nk33htkTaV7bW
	kfomdDQO7haNGJZ97EdgkmxuTfyecECxEpa1MTlxhW8Z49puM8XZhN104LBF4abbA0FB
	73dfU0fgAoelln9UWDpfCxOBgHavL4CNojlH8=
MIME-Version: 1.0
Received: by 10.210.41.1 with SMTP id o1mr2307732ebo.59.1242855397317; Wed, 20 
	May 2009 14:36:37 -0700 (PDT)
In-Reply-To: <1242833706.3392.1.camel@fz.local>
References: <1f29b8940905200743j4f8da5a8rf43fa7348878dc3a@mail.gmail.com>
	<1242833706.3392.1.camel@fz.local>
Date: Wed, 20 May 2009 16:36:37 -0500
Message-ID: <1f29b8940905201436n2b1400b7w102fda6d59a0a4da@mail.gmail.com>
From: Chris Umphress <umphress@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Datecheck command (date comparison)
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
X-List-Received-Date: Wed, 20 May 2009 21:36:44 -0000

On Wed, May 20, 2009 at 10:35 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> can't this just be done with the variables Bean introduced with his
> datehook stuff[0]? $YEAR, $MONTH, $DAY, $HOUR, $MINUTE, $SECOND and
> $WEEKDAY.
> Though I never used this myself.
>
> [0] http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00274.html

Hmm, it would have been nice to know about this before. I haven't
succeeded in getting these variables to work so far today though. The
"set" command doesn't reflect that they exist, "echo $WEEKDAY" just
shows a blank line, and an if statement utilizing the variables always
returns "error: false"

Am I missing something?

-- 
Chris Umphress <http://www.epicvoyage.org>


