Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lq5N6-0006Cf-Nh
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2009 08:53:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lq5N5-0006Bx-9v
	for grub-devel@gnu.org; Sat, 04 Apr 2009 08:53:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lq5N0-00067i-Mx
	for grub-devel@gnu.org; Sat, 04 Apr 2009 08:53:14 -0400
Received: from [199.232.76.173] (port=42246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lq5N0-00067f-JW
	for grub-devel@gnu.org; Sat, 04 Apr 2009 08:53:10 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:60640)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lq5Mz-0006AV-Ub
	for grub-devel@gnu.org; Sat, 04 Apr 2009 08:53:10 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1241694tia.10
	for <grub-devel@gnu.org>; Sat, 04 Apr 2009 05:53:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HKz3NSbOQtf3XD6fWayHdsXxFakdvUUA5CXFz8kQ1kU=;
	b=EOQmzMzdf+UoQU/64jFU3C7UA/yTVv0JEgFprK4rgjYAS0rFGachY4zu++Epu7AKWH
	MJ+5Ak2HDdSORyQRxGfclBwX4HrdMFqYT7ZUMbsoGAze4A6n4Q8LAncdwYfVXF06fnEM
	n8j9GT4CUqkHhO5VURyhhM68FikI+isdhr/6k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GFHDJHApU8Thu37pCOyDcTS2hKbCRb+GnjrVe7LpeXq4QHBUz4wqKuGFVe3AJdU54h
	KW5YFKFf/kuMb8Ml9nnKJrBssAfFkGYVMfVtdKDRnAJtOyb+EPLHg4CvLhPDMreWZ2+D
	5XdgPU3HP74GbVPA+MBgA4mo3UQgwCuT6v87g=
MIME-Version: 1.0
Received: by 10.110.7.18 with SMTP id 18mr3351579tig.8.1238849587944; Sat, 04 
	Apr 2009 05:53:07 -0700 (PDT)
In-Reply-To: <200904041830.27016.okuji@enbug.org>
References: <200904041830.27016.okuji@enbug.org>
Date: Sat, 4 Apr 2009 20:53:07 +0800
Message-ID: <ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Sat, 04 Apr 2009 12:53:15 -0000

On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> I've undone r2063, since we're still discussing how to / not to split modules.
> Bean, you must respect teamwork. If you are unable to follow such a
> fundamental rule, I will have to disable your permission.

Hi,

I thought the previous mail is about replacing grub_printf with
grub_dprint, I'm ok with that. This patch has been in mail list for
sometime, it is essential to get a working display in intel macs.

-- 
Bean


