Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mp56M-0007FL-Pl
	for mharc-grub-devel@gnu.org; Sat, 19 Sep 2009 14:56:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mp56L-0007FG-7H
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:56:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mp56F-0007F1-PG
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:56:03 -0400
Received: from [199.232.76.173] (port=44028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mp56F-0007Ey-Jd
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:55:59 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:38053)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1Mp56D-0003hb-MF
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:55:58 -0400
Received: by bwz20 with SMTP id 20so1670288bwz.42
	for <grub-devel@gnu.org>; Sat, 19 Sep 2009 11:55:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zl57MLalwSlANiRIHRGAdVx8tc/ocADGO002jQJH/A4=;
	b=v7VmOPsnHQcFi3xI7AWu4gfnNTulIFgYdtFy93h1Jw9QVRqDZpulY6pF0jRRoJxkS1
	AWTxrFWyCNZZqS9qvnr7+69MABo8A2Z6YMK38Amxp0tJpT6/yc5CVDgYngGibh551uot
	9pmBnG9OgZRJ1YGN/1tKqXgPDuI6Xib2TMtSU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Kx4eG7zczwyKgo8z7lsC+Iz/Mre7xpEKH+d06cyX4CejEIANw+xgCjsd2omF3k/bsQ
	Sm4PP71uY11a2PX+DuA8qkmxGmoIc/3c7+UlBbxH4WJHjaxVYb/QucFxt9lvYeMicpoP
	BFE9A8KUL9UI2oQj7KgH6fPd+V7LBSF0PxPzQ=
MIME-Version: 1.0
Received: by 10.239.181.67 with SMTP id l3mr244394hbg.201.1253386555535; Sat, 
	19 Sep 2009 11:55:55 -0700 (PDT)
In-Reply-To: <a5d587fb0909191145k7474fd01l12bf89ca94e15f68@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909191145k7474fd01l12bf89ca94e15f68@mail.gmail.com>
Date: Sat, 19 Sep 2009 13:55:55 -0500
Message-ID: <2e59e6970909191155m638c523fg7540528f37223f12@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sat, 19 Sep 2009 18:56:05 -0000

On Sat, Sep 19, 2009 at 1:45 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
> Hello
>
> why does the menu system have a glyph drawing function?
>
> Is the one in font.c not suitable?
>
> Why are there two methods for returning text width and height, one in
> gfx_region in pixels, the other in text_region in characters? Does
> size in characters make any sense? There might be proportional fonts
> or at least fonts of different size in the future.

Pixels and proportional fonts are meaningless to a serial console.

>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


