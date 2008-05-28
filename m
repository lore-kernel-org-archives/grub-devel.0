Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K19vv-0007sg-Kf
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 20:54:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K19vt-0007s3-LO
	for grub-devel@gnu.org; Tue, 27 May 2008 20:54:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K19vr-0007rJ-Rk
	for grub-devel@gnu.org; Tue, 27 May 2008 20:54:25 -0400
Received: from [199.232.76.173] (port=34481 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K19vr-0007rG-Pp
	for grub-devel@gnu.org; Tue, 27 May 2008 20:54:23 -0400
Received: from wr-out-0506.google.com ([64.233.184.233]:2599)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregg.drwho8@gmail.com>) id 1K19vr-00074N-Hu
	for grub-devel@gnu.org; Tue, 27 May 2008 20:54:23 -0400
Received: by wr-out-0506.google.com with SMTP id 57so1688552wri.12
	for <grub-devel@gnu.org>; Tue, 27 May 2008 17:54:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=A5iZBeT9yB6CizVKcCEe50UTgUEZlLZiFMttFWBLiaM=;
	b=M2K7NPhvLwC5hdBGhZU5C/ZFspd5q8ocvpHQ9YMGpqJeUvQbsVQKiT7Bin6Lcb4zYfL5n2uvyWZ2x49vVJfMiff0UBLX/Vt2ExwgVf/gQQt3PENXs7rv0p0H+zgBRmvQESEvktWlk3bU6RIRrpA9KvoPlELTcGz+GM1KUbc4NL8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=xDr/Hpp/x0aoOY33Vy59PFszBL/Mwwu3R7Qz4Q6+l9pTvOWXzf/7zK0os4qDvBbPCKgIVLwN2BIKR44BAI56ykAjf3ewniWNRhGeE7RWvY+MceVJJZZcCq0IRSxkhvSyKrZWCHNFD0jEpxOS2mtNL2U60VmJCfZHEAoqSKyaCTs=
Received: by 10.100.214.19 with SMTP id m19mr2469820ang.50.1211936062116;
	Tue, 27 May 2008 17:54:22 -0700 (PDT)
Received: by 10.100.57.18 with HTTP; Tue, 27 May 2008 17:54:22 -0700 (PDT)
Message-ID: <18d205ed0805271754g489dbb6bi5c9180ecdfa5e2e1@mail.gmail.com>
Date: Tue, 27 May 2008 20:54:22 -0400
From: "Gregg Levine" <gregg.drwho8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <cbce21fb0805262206g25672b5dve679da1f9cf054a3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <cbce21fb0805262206g25672b5dve679da1f9cf054a3@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-install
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
X-List-Received-Date: Wed, 28 May 2008 00:54:26 -0000

On Tue, May 27, 2008 at 1:06 AM, E. R <elhamrastgoo@gmail.com> wrote:
> hi!
> i can't install grub2 into sdb hard, it install in sda but dont install in
> sdb, how to do  it?
>
> --
> e.r
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
(Reposting my earlier message from another known working ID because it
hasn't arrived from my regular one. Please complain directly if it
finally does regarding duplicates.)

Hello!
Instead of repeating the earlier question, why not present us with
more information on your setup?

Also please try not to use the Google Mail HTML mail settings for all
communications, it is not the default setting, plain text is. This
list, and all for the GNU lists, prefer to use plain text e-mail.
-- 
Gregg C Levine gregg.drwho8@gmail.com
"This signature was once found posting rude
 messages in English in the Moscow subway."


