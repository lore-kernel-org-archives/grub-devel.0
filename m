Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh24N-0001Gi-5U
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh24L-0001G6-MQ
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh24H-0001EH-Hl
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:45 -0400
Received: from [199.232.76.173] (port=38079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh24H-0001EB-7w
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:41 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:49304)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh24G-0002hB-ND
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:40 -0400
Received: by fxm26 with SMTP id 26so1930745fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 07:04:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8J8imSaDuId3u4Efj7xvwxwyX3SSyrkSITmPNaR+QtU=;
	b=RnV2u64WXTjZOJPqIlQ5jBkZ9VsxRbwhMoScKSsZZYOlG3QpNQdC/gVGKbkhcSmriy
	39eB3El589b22BXZuPLiPuBHGB7zEW+GC60WICRzXDfMCKx8LYxaDgHj3ddvbeMHqec6
	ZbW+I5kCmLqaGU4XMhlCxT8aOdqsD6XLyk9+E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CiFomYBZgzWtmoBVL40wF58L/e2SZ2xlSn8xzwdBundF7HoCK2UrZbS8LgwYPLT8eS
	nCFMMCHQVCc5WCL+GnOW9uPFybNVjTQ46Tq0M4S5WMKHhM+YpXbTpznYmcWc+rJEeilL
	5j8IZr1gbjCJufK/ThvbRZmFwyMCue26J0NDc=
MIME-Version: 1.0
Received: by 10.204.153.13 with SMTP id i13mr941540bkw.161.1251468279180; Fri, 
	28 Aug 2009 07:04:39 -0700 (PDT)
In-Reply-To: <20090828124803.GC15030@thorin>
References: <20090825211317.GA23440@thorin>
	<793523500908262120t65a88100y25f6c5e75a4979e0@mail.gmail.com>
	<20090828124803.GC15030@thorin>
Date: Fri, 28 Aug 2009 16:04:39 +0200
Message-ID: <d7ead6de0908280704k4054354emb195f192ecaaa3c5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove framework for external modules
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
X-List-Received-Date: Fri, 28 Aug 2009 14:04:46 -0000

>> (footnote) We are applying GPL license to these modules, but they'll
>> never end up in the grub tree. Our requirements are too weird. You
>> won't want to merge this code, believe me.
>
> I understand. =A0Good luck with it!
This case is exactly something external module build want to prevent.
If it wasn't available people wanting weird thing would be likely to
end up with a badly maintained unsynced own fork. In turn this fork is
likely to cause repeat of old bug reports on savannah. (I know posting
fork bugs to savannah isn't appropriate but we have inapropriate bug
reports even now (e.g. bugs in debian build system))
>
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


