Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfjAR-0002SJ-0P
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 19:41:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfjAO-0002Qd-S3
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:41:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfjAJ-0002JY-W7
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:41:35 -0400
Received: from [199.232.76.173] (port=42432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfjAJ-0002JK-Ow
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:41:31 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:38039)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfjAJ-00022l-9b
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:41:31 -0400
Received: by bwz22 with SMTP id 22so2307809bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 16:41:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JJp3OHZTfZT1Qq6TcWpe+LX3vDX/LxKgcJKfjPAM0Eg=;
	b=I4eCMhlOnpCpk/w2BQrmZsOV3Jfz2T3wZmRHHQtjVnETXmts8u1309g7KRD7Z/mMFO
	OYMxWuHPZCYe/Bg4XINm4r7etA9BHq62TlgRHqZCJeWQ9/M8itN5KbvaCcVW6HlgRz0+
	/6MKVisalV8ehbnU/WZjt3O9KO6nXfq0ezxos=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XATRrM4ky2TaOvZN1Cz6E/oaS/MzWNaNyYps8K7ZQG6KWBEvVrOmFlxbniCH0NA//1
	eYxxrh/nV1xm89N1bmBaUziRX9hvfJxxqXGGt0Flt2waIva2aKPR7W+ZAz9Wuwhvurop
	Df6fsS562I0wric8/H2GxTUDgv+zAT6GAbzQA=
MIME-Version: 1.0
Received: by 10.204.151.207 with SMTP id d15mr517626bkw.137.1251157289915; 
	Mon, 24 Aug 2009 16:41:29 -0700 (PDT)
In-Reply-To: <20090824223006.GA25093@thorin>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
	<d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
	<20090824223006.GA25093@thorin>
Date: Tue, 25 Aug 2009 01:41:29 +0200
Message-ID: <d7ead6de0908241641t713bda3bt4c47397b0548fd14@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 24 Aug 2009 23:41:37 -0000

On Tue, Aug 25, 2009 at 12:30 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 09:14:48PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
>> > Hi,
>> >
>> > This patch fixes a few size limits of xfs fs.
>> Ping
>
> Isn't this already in SVN ?
>
No.
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


