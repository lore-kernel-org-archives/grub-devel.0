Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTpCt-0003pD-5I
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 21:06:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTpCr-0003oz-Lv
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:06:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTpCq-0003oP-6Z
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:06:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTpCp-0003oF-V5
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:06:07 -0500
Received: from nf-out-0910.google.com ([64.233.182.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1JTpCp-0001kJ-IT
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:06:07 -0500
Received: by nf-out-0910.google.com with SMTP id f5so1097225nfh.26
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 18:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=uTZiRLjEEV5w+JyfoCbRagMXgfghcPmpn2tI4bad6+w=;
	b=UAm0IdVRpeD4VZ00QFD2Sajb1buwLfUzfXF9hATeV/bixm7p1wHMFXVv8kwXKKxgxK5Unr65Fd4WUHAm7GzPoGISVZBpge8B98kKN096CzOlic7G6jnXk6iFeKNwDxLDNBz2HXsPi7NDyKcS08IK1JS+ELFdj1IBeEzHk7uZ360=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=AuOFQjGFqMN8IViaBnbttGdaomuNelktaYQ0DW+npMtGr0CvD4ilAg3FiRX3sd/pYWZ9fBmohak0GLt4TjbtQDjSR3DZBdSFRtwKVYqxCbMxYTAHKwXxsugSlp07jqvpxHqrx0fke+nILDXb9TWot3vGFr5KnS1UVHH88OrGpjc=
Received: by 10.142.126.17 with SMTP id y17mr3065517wfc.170.1203991565187;
	Mon, 25 Feb 2008 18:06:05 -0800 (PST)
Received: by 10.142.212.4 with HTTP; Mon, 25 Feb 2008 18:06:05 -0800 (PST)
Message-ID: <511f47f50802251806w6ed7e8f3wafd658a2de73cc18@mail.gmail.com>
Date: Tue, 26 Feb 2008 07:36:05 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Tue, 26 Feb 2008 02:06:09 -0000

>
>  Message: 5
>  Date: Mon, 25 Feb 2008 21:53:19 +0800
>  From: Bean <bean123ch@gmail.com>
>  Subject: Re: grub2 doesn't parse .jpeg files
>  To: "The development of GRUB 2" <grub-devel@gnu.org>
>  Message-ID:
>         <ca0f59980802250553u2f0f7b0amcba5b41e6388fed1@mail.gmail.com>
>  Content-Type: text/plain; charset=ISO-8859-1
>
>  On Mon, Feb 25, 2008 at 9:45 PM, shirish <shirishag75@gmail.com> wrote:
>  > Hi all,
>  >           I'm using grub 1.96+20080203-1ubuntu1 . Now in the directory
>  >  /usr/share/images/desktop-base/ there are quite few images which are
>  >  there. While some of the images work some didn't . Especially the
>  >  .jpg/,jpeg files. (I don't remember which extension it was for I'm on
>  >  a different machine atm. )
>  >           Another thing can one have any stuff from deviantart.com or
>  >  openclipart.org which is .png & has the required resolution or not? I
>  >  just have to add it to the path & that's it or something else also has
>  >  to be done?
>  >  --
>
>  Please upload the ones that doesn't work.
>
>  --
>  Bean

>  ------------------------------

Hi all,
 I think I know why the .jpg & the .svg files don't work. This is the
section of /boot/grub/grub.cfg

### BEGIN /etc/grub.d/05_debian_theme ###
insmod png
if background_image
(hd0,1)/usr/share/images/desktop-base/debblue-1600x1200.png ; then
  set color_normal=black/black
  set color_highlight=magenta/black
else
  set menu_color_normal=cyan/blue
  set menu_color_highlight=white/blue
fi
### END /etc/grub.d/05_debian_theme ###


And there is a module called png.mod

shirish@Mugglewille:~$ ll -h /boot/grub/png.mod
-rw-r--r-- 1 root root 6.1K 2008-02-09 20:01 /boot/grub/png.mod

I'm guessing this is the reason those are parsed while others are not.
And I can see all the other images in the browser.  Maybe there needs
to be svg.mod & jpg.mod . There are no modules with this name in the
/boot/grub/ directory.

-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


