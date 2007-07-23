Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ID5bt-0007Kq-O9
	for mharc-grub-devel@gnu.org; Mon, 23 Jul 2007 17:38:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ID5br-0007KD-Tp
	for grub-devel@gnu.org; Mon, 23 Jul 2007 17:38:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ID5bp-0007JA-Qd
	for grub-devel@gnu.org; Mon, 23 Jul 2007 17:38:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ID5bp-0007J6-Kc
	for grub-devel@gnu.org; Mon, 23 Jul 2007 17:38:29 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1ID5bp-0003Jj-6d
	for grub-devel@gnu.org; Mon, 23 Jul 2007 17:38:29 -0400
Received: by ug-out-1314.google.com with SMTP id 34so40820ugf
	for <grub-devel@gnu.org>; Mon, 23 Jul 2007 14:38:27 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:disposition-notification-to:date:from:user-agent:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=GuTlpT4TEzLaNkxjnFZknpMQC+lBG6CRD7KAvHl3ml32BE9YrTx/qO0glC4EMneuUStzh4oh8C6JBOnv9UuGeSYxJlJe0z62V6gG07WuUfT4bCKUuJWTwV5WG21yLG8RKkoU0MDG5UiQM79IjNI0WnnPYNnJ1fBEpDk8PsYEKu8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:disposition-notification-to:date:from:user-agent:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=Ko+4G0P6tRGk2JgdxeC5CwLKfC1bfQQb9evJOwccqwN3uPbqwzbClPqVhGEV4VQW/EEQjw7Rj7FcUWe5Nv0HYJn2jN4o5kUlnwo0DfSXXbm4ebzPDTUbTnRSztXHI1Pu4vuU/tnpQ4+11+tlwhBxUWZ4UTPTQmWLMzeUKzLz9M0=
Received: by 10.67.121.18 with SMTP id y18mr126599ugm.1185226707227;
	Mon, 23 Jul 2007 14:38:27 -0700 (PDT)
Received: from ?82.249.141.81? ( [82.249.141.81])
	by mx.google.com with ESMTPS id i4sm13865724nfh.2007.07.23.14.38.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 23 Jul 2007 14:38:23 -0700 (PDT)
Message-ID: <46A51FC8.8050402@gmail.com>
Date: Mon, 23 Jul 2007 23:38:16 +0200
From: Julien RANC <julien.ranc@gmail.com>
User-Agent: Thunderbird 1.5.0.12 (X11/20070604)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
In-Reply-To: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Implentation of password and lock commands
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
X-List-Received-Date: Mon, 23 Jul 2007 21:38:32 -0000

Hi everyone,

I am currently trying to get involved actively in the Grub 2 
development. I decided to start by (re)implementing the commands 
"password" and "lock" from Grub Legacy, that are currently missing in 
Grub 2.

For now, I can successfully set a password in the grub.cfg file, read 
it, retrieve it, and block access to command line and edition mode until 
the password is verified. This seems to me a good start :)

I hope I will have a first patch to propose in the weeks to come. As I 
am in the beginning of this implementation, I was wondering if there was 
anything more than what was implemented in Grub Legacy that was 
required, wished, or though about concerning this matter ? All comments 
and suggestions are indeed welcomed.

-- 
Julien RANC
julien.ranc@gmail.com



