Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UTC7M-0006p1-83
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2013 10:16:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34231)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTC7E-0006mj-KY
	for grub-devel@gnu.org; Fri, 19 Apr 2013 10:16:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTC7D-0000rv-BT
	for grub-devel@gnu.org; Fri, 19 Apr 2013 10:16:40 -0400
Received: from mail-la0-x230.google.com ([2a00:1450:4010:c03::230]:46323)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTC7D-0000rn-3c
	for grub-devel@gnu.org; Fri, 19 Apr 2013 10:16:39 -0400
Received: by mail-la0-f48.google.com with SMTP id fq13so2480824lab.7
	for <grub-devel@gnu.org>; Fri, 19 Apr 2013 07:16:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type:content-transfer-encoding;
	bh=ZzRjz/h5g+VypdT4TcSxgUFn3Rwt7qdwuBLWo/a3SqM=;
	b=sJB2TNsCRh2KxdGjfjwykQa75PfeiZFz6OCKQCqnnjdg8LnRdREZY2tAWsNUVEQTqF
	mBnilEx0iijHfywPHPqqxEL+0oDiuLjUFzEqAqz1V6Dc9BF2czZNVjQEEVkqqoLJEr8o
	k9fmbccKPVzS6K6/GhozI6SmJAqq3hmWT/SdIiCmFRRfyeyhPthUhZlIIoJL7mgDny6C
	3UX5SbtnSXTjcAUXUSWFm7rAZfEKC5mE4V2fp4YuWw4i+qLKszCpIXZqqIAnGHG1bTn6
	9zYTCHwbUinxhuY+4UPmuCV4K5cNre93pG4RsjxKNJc2qpKZ2yF3ZQQocMSuOn0lzWyZ
	z3Kw==
X-Received: by 10.112.128.231 with SMTP id nr7mr8122320lbb.26.1366380998122;
	Fri, 19 Apr 2013 07:16:38 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id i4sm387441lag.1.2013.04.19.07.16.37
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 19 Apr 2013 07:16:37 -0700 (PDT)
Date: Fri, 19 Apr 2013 18:16:36 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [3/4] [PATCH] start angle (option of circular_progress) is
	measured in unusual quantities
Message-ID: <20130419181636.0621e195@opensuse.site>
In-Reply-To: <2436865.mmQVWtOiim@icedphoenix>
References: <2436865.mmQVWtOiim@icedphoenix>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Apr 2013 14:16:46 -0000

В Fri, 12 Apr 2013 11:27:21 +0400
Vladimir Testov <vladimir.testov@rosalab.ru> пишет:

> >I think "XXX deg" is enough. It avoids confusion with single/plural
> >forms and we just need something to distinguish from plain number.
> 
> Maybe we should use all three keywords - "deg", "degree", "degrees" ?
> 

I do not see any real need for it.

> >Please add also documentation for it.
> 
> Ok. Please tell me where and how should I do it. :)
> 

docs/grub.texi, section Theme file format. I assume it should go
somewhere in Component properties.

