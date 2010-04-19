Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3m12-0001kj-Db
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 04:07:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3m11-0001kX-0E
	for grub-devel@gnu.org; Mon, 19 Apr 2010 04:07:35 -0400
Received: from [140.186.70.92] (port=57779 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3m0V-0001XF-SB
	for grub-devel@gnu.org; Mon, 19 Apr 2010 04:07:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3m03-0000Pd-HC
	for grub-devel@gnu.org; Mon, 19 Apr 2010 04:06:59 -0400
Received: from mail-iw0-f202.google.com ([209.85.223.202]:61355)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3m02-0000PE-9F
	for grub-devel@gnu.org; Mon, 19 Apr 2010 04:06:34 -0400
Received: by iwn40 with SMTP id 40so3181534iwn.1
	for <grub-devel@gnu.org>; Mon, 19 Apr 2010 01:06:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:received:message-id
	:subject:from:to:content-type;
	bh=rK1DZOUvv2c8aprBlvy9TAtzXLTaspFPq+O9BmlrEeo=;
	b=U/fI/myKjhP93282XaGzbZaR8J6BwXLGy6EwD47dwUdz6rQA891fZwikhCWs5MkMaQ
	toBT+kN7KvK2jo33DMcKGt0spbjfEcTntFq5I2kINgBp88h9M7asf0bmTH1BUjS0aaAc
	X9tHY6qLogauCvmXiiSOtujHIGmrfRgGm6PRI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=RbSY+w7JKHSm4aQpLfZo6W3cTFrTPUEL+W2klEoyDH9rYeoilxNrqTFLMOfGniCJ7d
	JVtt/V+dGk8WJLdlHfhPGJjNcxgLXR/wtCZEqpdGZSNmxWTqsXHcBtY9ppFmIKLZgElA
	F4yNA1oJ4o8+mMnWpm1e2InjpJB+fHrTguJzg=
MIME-Version: 1.0
Received: by 10.231.183.67 with HTTP; Mon, 19 Apr 2010 01:06:32 -0700 (PDT)
Date: Mon, 19 Apr 2010 16:06:32 +0800
Received: by 10.231.161.143 with SMTP id r15mr1800385ibx.62.1271664392376; 
	Mon, 19 Apr 2010 01:06:32 -0700 (PDT)
Message-ID: <u2jf3566d61004190106od2513c63te63341d5854c5f1d@mail.gmail.com>
From: Bai Shuwei <baishuwei@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: how to compile the grub legacy on AMD64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 08:07:35 -0000

HI, All:
    When i compile grub on my AMD64, i get the error for configure
command without options. And it is successful when i use the
./configure --host=i386-linux, i use the cross-compile tool. But i get
the 32bits binary grub.

 grub$ file grub-0.97/grub/grub
grub-0.97/grub/grub: ELF 32-bit LSB executable, Intel 80386, version 1
(SYSV), dynamically linked (uses shared libs), not stripped

I want to run the grub tool on the AMD64 system. But the grub will not
work on my system.  And the grub2.0 has replace grub1.0 in the apt
mirror. I cannot download the grub from source mirror. So i want to
know how to compile the grub-v1.0 on my AMD64 to generate grub command
run on my system, or where i can download the old grub package,
thanks!

Best regards

Bai Shuwei



-- 
Love other people, as same as love yourself!
Don't think all the time, do it by your hands!

E-Mail: baishuwei@gmail.com


