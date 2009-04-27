Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyKOu-0002jc-KE
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 02:33:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyKOt-0002ha-1L
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:33:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyKOo-0002cm-95
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:33:10 -0400
Received: from [199.232.76.173] (port=38041 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyKOo-0002cU-5F
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:33:06 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:19290)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LyKOn-0008ID-O5
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:33:06 -0400
Received: by ti-out-0910.google.com with SMTP id b6so262605tic.10
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 23:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xNYlCC5rlftew6emTFkB1MPGXzqPFMPLwRAElQEAcmg=;
	b=x/2Qs9CRbZjXP5oW+MneThacweWWjNqSeUDRCBT3kIO6uwJsJ6CbeU1EuWI/jb6S5a
	S0YfW/RqullSETwx1ldqc5bAO+z06ffprG+zOiWZJtJo9157LfbEZULdky8GDx3Z7j3j
	egprAaOOT1WaPYUXFVHgwh2RvyML9z7S2sVTA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=tII37NR/Ujz2Z29PW4ansmniBZtI5gEGUCKsuG4YAkZxCo+gDkniPeN0VpRvcTZGWs
	ZODdvaxUXSbFbgSBG6YFJAVOzERM8eCk1MTjMX16evqLCNSC00T5ll6vQK6KPsxAs3+i
	QypM/mLRML4+tOQbnWA7cEKk6VYT8qfJNpvLE=
MIME-Version: 1.0
Received: by 10.110.105.5 with SMTP id d5mr312857tic.6.1240813983920; Sun, 26 
	Apr 2009 23:33:03 -0700 (PDT)
In-Reply-To: <ca0f59980904201411s199f15d9x2de2d9f4436e9ff2@mail.gmail.com>
References: <ca0f59980904201411s199f15d9x2de2d9f4436e9ff2@mail.gmail.com>
Date: Mon, 27 Apr 2009 14:33:03 +0800
Message-ID: <ca0f59980904262333i615b332du8bdb915fdb541897@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use symbol database to maintain module dependence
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
X-List-Received-Date: Mon, 27 Apr 2009 06:33:11 -0000

Hi,

ping ?

On Tue, Apr 21, 2009 at 5:11 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch add a new tool grub-symdb to manage symbol database and
> update module dependence as required. The build process is greatly
> simplified, moddep.lst, def-*.lst, und-*.lst are not generated
> anymore. grub-symdb will read the module files and update modsym.lst
> and moddep.lst automatically.
>
> --
> Bean
>



-- 
Bean


