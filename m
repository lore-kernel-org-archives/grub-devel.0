Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRIgY-0004xM-96
	for mharc-grub-devel@gnu.org; Tue, 13 Mar 2007 21:53:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRIgW-0004xH-Rk
	for grub-devel@gnu.org; Tue, 13 Mar 2007 21:53:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRIgV-0004x5-G6
	for grub-devel@gnu.org; Tue, 13 Mar 2007 21:53:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRIgV-0004x2-Ae
	for grub-devel@gnu.org; Tue, 13 Mar 2007 20:53:47 -0500
Received: from nf-out-0910.google.com ([64.233.182.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <borochan@gmail.com>) id 1HRIff-0004Ix-7T
	for grub-devel@gnu.org; Tue, 13 Mar 2007 21:52:55 -0400
Received: by nf-out-0910.google.com with SMTP id n15so9827nfc
	for <grub-devel@gnu.org>; Tue, 13 Mar 2007 18:52:54 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=FaAQI9iFDoaAYnngHJ6T99zVTmP3/wVrJljRjmwA1uS8cyFh16U8OolXEo3Wxh8hAXPdqknT8f8CjRvxc07MhGvWaHbJi8YNq36yQr0zGO3Y0PkXXNApIJDAX0r/Y+PqSQ7SXmHx+tcD2gezURtG36qDPzY1eqa786apHG4gUW8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=FplGL7RNAjw4D7c2SWGroYcOeZgFBjMDJkHV8whuC2irC66Yf6zYjnTY16NyEvWd4zBZ7ZtZTH5pHuF2oTqYts/bKSnHc8lTAunpUdBnepxeR/JQDR4rl1jVj/AwrlAbOHauruqbx/XwRDa9WPRYqirD0xTZKVo8Mm7/fX0uCRs=
Received: by 10.78.138.14 with SMTP id l14mr762715hud.1173837172522;
	Tue, 13 Mar 2007 18:52:52 -0700 (PDT)
Received: by 10.78.50.16 with HTTP; Tue, 13 Mar 2007 18:52:52 -0700 (PDT)
Message-ID: <7e62748d0703131852s595befe2u97bed118d5786dc8@mail.gmail.com>
Date: Wed, 14 Mar 2007 10:52:52 +0900
From: "Brandon Sho" <borochan@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87veh571ya.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200703051817.19982.okuji@enbug.org> <87zm6q82l0.wl@dekkers.cx>
	<87ird893tp.wl@dekkers.cx> <200703121845.33472.okuji@enbug.org>
	<87veh571ya.wl@dekkers.cx>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Google Summer of Code 2007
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
X-List-Received-Date: Wed, 14 Mar 2007 01:53:49 -0000

I agree wholeheartily with Jeroen's last paragraph below.

Some might even add that this should have been done sooner
.
As an observer I have not noticed any remarkable gain or needed
functionality added for quite some time.   Its been years and you
still don't have a production version..   And you should at least
attempt for the legacy features as a proof of stability and then later
you can add features as it matures.

Darel Henman

On 3/13/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
..... snipped

> Personally I think one of the important things we have to do is making
> GRUB2 a suitable replacement for GRUB Legacy. This means implementing
> all the features from GRUB Legacy that GRUB2 doesn't have yet, making
> sure that the installer and other tools are all in a good state,
> etc. It's a bit difficult to make a task out of that, but IMHO it's
> time that GRUB2 gets ready for production use.
>
> Jeroen Dekkers


