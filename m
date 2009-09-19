Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mp4wg-0008MU-WF
	for mharc-grub-devel@gnu.org; Sat, 19 Sep 2009 14:46:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mp4wf-0008MI-0W
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:46:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mp4wd-0008M6-GQ
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:46:03 -0400
Received: from [199.232.76.173] (port=41432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mp4wd-0008M3-CC
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:46:03 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:58983)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mp4wc-0002JZ-V2
	for grub-devel@gnu.org; Sat, 19 Sep 2009 14:46:03 -0400
Received: by fg-out-1718.google.com with SMTP id 22so688520fge.12
	for <grub-devel@gnu.org>; Sat, 19 Sep 2009 11:45:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=V+6OYUnxMO3BJIDx8LDAIPRgM9rMlvI+FgAAVYrlvFs=;
	b=ZYIlUBIKYLMb0HWZT2jbW2cETm6JP37bqCdnfFroIaDJlwm9nm/y2Nh1QVbqyFtbeL
	Q/1MnE6IegQrTfwXbYSkKtYiT+Amlmq2ldbMLyHq79xBsY/cLYDnvoaX6Z9MJMBFwNM1
	/KggnOuXfUsDPvKcu7HlQvG9mFhGrQpazzzAo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=YTiqKJ8FgY5ZJPx1vrY2ZS/NlGwMLK8v2kKOn1LnV2Msq455Sm5T4pQn9fZl4nZQKH
	ACMoPusOH7Ktv8GgOkSmNVZIwtWsYHHKpI66xWOrPDnvR+rrb7C5xFwRyRSeTO3JkobG
	scCsFvTSCpE4rBIgU2J6ypkYKuEBxBJ3o9mkA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.221.25 with SMTP id t25mr3000482fgg.19.1253385957868; Sat, 
	19 Sep 2009 11:45:57 -0700 (PDT)
In-Reply-To: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
Date: Sat, 19 Sep 2009 20:45:57 +0200
X-Google-Sender-Auth: 79b57f07fed8174c
Message-ID: <a5d587fb0909191145k7474fd01l12bf89ca94e15f68@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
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
X-List-Received-Date: Sat, 19 Sep 2009 18:46:05 -0000

Hello

why does the menu system have a glyph drawing function?

Is the one in font.c not suitable?

Why are there two methods for returning text width and height, one in
gfx_region in pixels, the other in text_region in characters? Does
size in characters make any sense? There might be proportional fonts
or at least fonts of different size in the future.

Thanks

Michal


