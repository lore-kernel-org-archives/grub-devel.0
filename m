Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IjJFJ-0000Ug-4z
	for mharc-grub-devel@gnu.org; Sat, 20 Oct 2007 14:40:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IjJFH-0000Sf-HX
	for grub-devel@gnu.org; Sat, 20 Oct 2007 14:40:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IjJFG-0000Rb-Nq
	for grub-devel@gnu.org; Sat, 20 Oct 2007 14:40:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IjJFG-0000RO-IJ
	for grub-devel@gnu.org; Sat, 20 Oct 2007 14:40:22 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IjJFG-0000Z9-7i
	for grub-devel@gnu.org; Sat, 20 Oct 2007 14:40:22 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IjJFD-0000PC-6P
	for grub-devel@gnu.org; Sat, 20 Oct 2007 20:40:21 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IjJEo-0001Ad-BK
	for grub-devel@gnu.org; Sat, 20 Oct 2007 20:39:54 +0200
Date: Sat, 20 Oct 2007 20:39:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20071020183954.GA4488@thorin>
References: <20071019201148.GA12298@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071019201148.GA12298@thorin>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] ASM_FILE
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
X-List-Received-Date: Sat, 20 Oct 2007 18:40:23 -0000


Committed.

On Fri, Oct 19, 2007 at 10:11:48PM +0200, Robert Millan wrote:
> 
> This fixes a build problem when standalone assembly files are used in
> modules rather than in kernel.
> 
> I'll commit if there are no objections.
> 
> -- 
> Robert Millan
> 
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)

> 2007-10-19  Robert Millan  <rmh@aybabtu.com>
> 
> 	* genmk.rb (Image): Copy `extra_flags' from here ...
> 	(PModule): ... to here.  Use it in `#{obj}: #{src}' rule.
> 
> diff -ur -x '*.mk' grub2/genmk.rb grub2.biosdisk/genmk.rb
> --- grub2/genmk.rb	2007-09-03 00:50:43.000000000 +0200
> +++ grub2.biosdisk/genmk.rb	2007-10-19 21:35:10.000000000 +0200
> @@ -143,10 +143,11 @@
>        fs = 'fs-' + obj.suffix('lst')
>        dep = deps[i]
>        flag = if /\.c$/ =~ src then 'CFLAGS' else 'ASFLAGS' end
> +      extra_flags = if /\.S$/ =~ src then '-DASM_FILE=1' else '' end
>        dir = File.dirname(src)
>  
>        "#{obj}: #{src}
> -	$(TARGET_CC) -I#{dir} -I$(srcdir)/#{dir} $(TARGET_CPPFLAGS) $(TARGET_#{flag}) $(#{prefix}_#{flag}) -MD -c -o $@ $<
> +	$(TARGET_CC) -I#{dir} -I$(srcdir)/#{dir} $(TARGET_CPPFLAGS) #{extra_flags} $(TARGET_#{flag}) $(#{prefix}_#{flag}) -MD -c -o $@ $<
>  -include #{dep}
>  
>  CLEANFILES += #{command} #{fs}

> 2007-10-19  Robert Millan  <rmh@aybabtu.com>
> 
> 	* genmk.rb (Image): Copy `extra_flags' from here ...
> 	(PModule): ... to here.  Use it in `#{obj}: #{src}' rule.
> 
> diff -ur -x '*.mk' grub2/genmk.rb grub2.biosdisk/genmk.rb
> --- grub2/genmk.rb	2007-09-03 00:50:43.000000000 +0200
> +++ grub2.biosdisk/genmk.rb	2007-10-19 21:35:10.000000000 +0200
> @@ -143,10 +143,11 @@
>        fs = 'fs-' + obj.suffix('lst')
>        dep = deps[i]
>        flag = if /\.c$/ =~ src then 'CFLAGS' else 'ASFLAGS' end
> +      extra_flags = if /\.S$/ =~ src then '-DASM_FILE=1' else '' end
>        dir = File.dirname(src)
>  
>        "#{obj}: #{src}
> -	$(TARGET_CC) -I#{dir} -I$(srcdir)/#{dir} $(TARGET_CPPFLAGS) $(TARGET_#{flag}) $(#{prefix}_#{flag}) -MD -c -o $@ $<
> +	$(TARGET_CC) -I#{dir} -I$(srcdir)/#{dir} $(TARGET_CPPFLAGS) #{extra_flags} $(TARGET_#{flag}) $(#{prefix}_#{flag}) -MD -c -o $@ $<
>  -include #{dep}
>  
>  CLEANFILES += #{command} #{fs}

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


